import { useState } from 'react';
import * as XLSX from 'xlsx';
import { supabase } from '../../lib/supabase';
import { Card, CardContent, CardTitle } from '../../components/ui/Card';
import { Button } from '../../components/ui/Button';
import { useAdminAuth } from '../../hooks/useAdminAuth';

interface ImportRow {
  company_name?: string;
  inventory_title?: string;
  scale_name?: string;
  scale_order?: number | string | null | undefined;
  question_text?: string;
  question_order?: number | string | null | undefined;
  question_type?: string;
  reverse_score?: string | boolean;
  band_min?: number | string | null | undefined;
  band_max?: number | string | null | undefined;
  band_label?: string;
  band_comment?: string;
}

export function Import() {
  const { requireAuth } = useAdminAuth();
  requireAuth();

  const [step, setStep] = useState<'upload' | 'preview' | 'confirm'>('upload');
  const [file, setFile] = useState<File | null>(null);
  const [previewData, setPreviewData] = useState<ImportRow[]>([]);
  const [errors, setErrors] = useState<string[]>([]);
  const [loading, setLoading] = useState(false);
  const [message, setMessage] = useState<{ type: 'success' | 'error'; text: string } | null>(null);
  const [importType, setImportType] = useState<'companies' | 'inventories' | 'scales' | 'questions' | 'bands' | 'full'>('full');

  const handleFileChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const f = e.target.files?.[0];
    if (!f) return;

    if (!f.name.match(/\.(xlsx|csv)$/i)) {
      setMessage({ type: 'error', text: 'Sadece .xlsx veya .csv dosyaları kabul edilir' });
      return;
    }

    setFile(f);
    setMessage(null);
    parseFile(f);
  };

  const parseFile = (f: File) => {
    const reader = new FileReader();
    reader.onload = (e) => {
      try {
        const data = new Uint8Array(e.target?.result as ArrayBuffer);
        const workbook = XLSX.read(data, { type: 'array' });
        const sheetName = workbook.SheetNames[0];
        const worksheet = workbook.Sheets[sheetName];
        const json = XLSX.utils.sheet_to_json(worksheet, { defval: '' });
        setPreviewData(json as ImportRow[]);
        setErrors([]);
        setStep('preview');
      } catch (err) {
        setMessage({ type: 'error', text: 'Dosya okunamadı: ' + (err instanceof Error ? err.message : 'Bilinmeyen hata') });
      }
    };
    reader.readAsArrayBuffer(f);
  };

  const validateRows = (rows: ImportRow[]): string[] => {
    const errs: string[] = [];
    rows.forEach((row, idx) => {
      const rowNum = idx + 2; // header + 1
      switch (importType) {
        case 'companies':
          if (!row.company_name) errs.push(`Satır ${rowNum}: Şirket adı zorunlu`);
          break;
        case 'inventories':
          if (!row.company_name) errs.push(`Satır ${rowNum}: Şirket adı zorunlu`);
          if (!row.inventory_title) errs.push(`Satır ${rowNum}: Envanter başlığı zorunlu`);
          break;
        case 'scales':
          if (!row.inventory_title) errs.push(`Satır ${rowNum}: Envanter başlığı zorunlu`);
          if (!row.scale_name) errs.push(`Satır ${rowNum}: Ölçek adı zorunlu`);
          if (row.scale_order == null || row.scale_order === '') errs.push(`Satır ${rowNum}: Ölçek sırası zorunlu`);
          break;
        case 'questions':
          if (!row.scale_name) errs.push(`Satır ${rowNum}: Ölçek adı zorunlu`);
          if (!row.question_text) errs.push(`Satır ${rowNum}: Soru metni zorunlu`);
          if (row.question_order == null || row.question_order === '') errs.push(`Satır ${rowNum}: Soru sırası zorunlu`);
          break;
        case 'bands':
          if (!row.scale_name) errs.push(`Satır ${rowNum}: Ölçek adı zorunlu`);
          if (row.band_min == null || row.band_min === '') errs.push(`Satır ${rowNum}: Min puan zorunlu`);
          if (row.band_max == null || row.band_max === '') errs.push(`Satır ${rowNum}: Max puan zorunlu`);
          if (!row.band_label) errs.push(`Satır ${rowNum}: Bant etiketi zorunlu`);
          break;
        case 'full':
          if (!row.company_name) errs.push(`Satır ${rowNum}: Şirket adı zorunlu`);
          if (!row.inventory_title) errs.push(`Satır ${rowNum}: Envanter başlığı zorunlu`);
          break;
      }
    });
    return errs;
  };

  const handleImport = async () => {
    const errs = validateRows(previewData);
    if (errs.length > 0) {
      setErrors(errs);
      setStep('preview');
      return;
    }

    setStep('confirm');
  };

  const executeImport = async () => {
    setLoading(true);
    setErrors([]);
    setMessage(null);

    try {
      let imported = 0;

      for (const row of previewData) {
        let companyId: string | null = null;
        let inventoryId: string | null = null;
        let scaleId: string | null = null;

        // 1. Company
        if (row.company_name) {
          const { data: existingCompany } = await supabase
            .from('companies')
            .select('id')
            .eq('name', row.company_name.trim())
            .single();

          if (existingCompany) {
            companyId = existingCompany.id;
          } else {
            const { data: newCompany, error } = await supabase
              .from('companies')
              .insert({ name: row.company_name.trim() })
              .select('id')
              .single();
            if (error) throw error;
            companyId = newCompany.id;
          }
        }

        // 2. Inventory
        if (row.inventory_title && companyId) {
          const { data: existingInventory } = await supabase
            .from('inventories')
            .select('id')
            .eq('company_id', companyId)
            .eq('title', row.inventory_title.trim())
            .single();

          if (existingInventory) {
            inventoryId = existingInventory.id;
          } else {
            const { data: newInventory, error } = await supabase
              .from('inventories')
              .insert({
                company_id: companyId,
                title: row.inventory_title.trim(),
                description: '',
                estimated_minutes: 20,
                kvkk_text: 'Kişisel verileriniz KVKK kapsamında işlenecek.',
                show_results_default: false,
                is_single_use: true,
                is_sample: false,
              })
              .select('id')
              .single();
            if (error) throw error;
            inventoryId = newInventory.id;
          }
        }

        // 3. Scale
        if (row.scale_name && inventoryId) {
          const { data: existingScale } = await supabase
            .from('scales')
            .select('id')
            .eq('inventory_id', inventoryId)
            .eq('name', row.scale_name.trim())
            .single();

          if (existingScale) {
            scaleId = existingScale.id;
          } else {
            const { data: newScale, error } = await supabase
              .from('scales')
              .insert({
                inventory_id: inventoryId,
                name: row.scale_name.trim(),
                order_index: row.scale_order || 1,
              })
              .select('id')
              .single();
            if (error) throw error;
            scaleId = newScale.id;
          }
        }

        // 4. Question
        if (row.question_text && scaleId) {
          const { data: existingQuestion } = await supabase
            .from('questions')
            .select('id')
            .eq('scale_id', scaleId)
            .eq('text', row.question_text.trim())
            .single();

          if (!existingQuestion) {
            await supabase.from('questions').insert({
              scale_id: scaleId,
              text: row.question_text.trim(),
              type: (row.question_type as 'likert' | 'multiple_choice') || 'likert',
              reverse_score: row.reverse_score === 'true' || row.reverse_score === true,
              order_index: row.question_order || 1,
              options_json: null,
            });
          }
        }

        // 5. Score Band
        if (row.band_label && scaleId && row.band_min !== undefined && row.band_max !== undefined) {
          const { data: existingBand } = await supabase
            .from('score_bands')
            .select('id')
            .eq('scale_id', scaleId)
            .eq('min_score', row.band_min)
            .eq('max_score', row.band_max)
            .single();

          if (!existingBand) {
            await supabase.from('score_bands').insert({
              scale_id: scaleId,
              min_score: row.band_min,
              max_score: row.band_max,
              label: row.band_label.trim(),
              comment: row.band_comment?.trim() || '',
            });
          }
        }

        imported++;
      }

      setMessage({ type: 'success', text: `${imported} satır başarıyla içe aktarıldı` });
      setStep('upload');
      setFile(null);
      setPreviewData([]);
      (document.getElementById('import-file') as HTMLInputElement).value = '';
    } catch (err) {
      setMessage({ type: 'error', text: 'İçe aktarma hatası: ' + (err instanceof Error ? err.message : 'Bilinmeyen hata') });
    } finally {
      setLoading(false);
    }
  };

  const downloadTemplate = () => {
    let headers: string[] = [];
    let sample: any[] = [];

    switch (importType) {
      case 'companies':
        headers = ['company_name'];
        sample = [{ company_name: 'İzgören Akademi Bursa' }];
        break;
      case 'inventories':
        headers = ['company_name', 'inventory_title'];
        sample = [{ company_name: 'İzgören Akademi Bursa', inventory_title: 'Kişilik Envanteri' }];
        break;
      case 'scales':
        headers = ['inventory_title', 'scale_name', 'scale_order'];
        sample = [{ inventory_title: 'Kişilik Envanteri', scale_name: 'Dışadönüklük', scale_order: 1 }];
        break;
      case 'questions':
        headers = ['scale_name', 'question_text', 'question_order', 'question_type', 'reverse_score'];
        sample = [
          { scale_name: 'Dışadönüklük', question_text: 'Yeni insanlarla tanışmaktan keyif alırım', question_order: 1, question_type: 'likert', reverse_score: false },
          { scale_name: 'Dışadönüklük', question_text: 'Sosyal etkinliklerden yorulurum', question_order: 2, question_type: 'likert', reverse_score: true },
        ];
        break;
      case 'bands':
        headers = ['scale_name', 'band_min', 'band_max', 'band_label', 'band_comment'];
        sample = [
          { scale_name: 'Dışadönüklük', band_min: 6, band_max: 12, band_label: 'Düşük', band_comment: 'İçe kapanık yapı' },
          { scale_name: 'Dışadönüklük', band_min: 13, band_max: 18, band_label: 'Orta', band_comment: 'Dengeli yapı' },
          { scale_name: 'Dışadönüklük', band_min: 19, band_max: 30, band_label: 'Yüksek', band_comment: 'Dışa dönük yapı' },
        ];
        break;
      case 'full':
      default:
        headers = ['company_name', 'inventory_title', 'scale_name', 'scale_order', 'question_text', 'question_order', 'question_type', 'reverse_score', 'band_min', 'band_max', 'band_label', 'band_comment'];
        sample = [
          {
            company_name: 'İzgören Akademi Bursa',
            inventory_title: 'Kişilik Envanteri',
            scale_name: 'Dışadönüklük',
            scale_order: 1,
            question_text: 'Yeni insanlarla tanışmaktan keyif alırım',
            question_order: 1,
            question_type: 'likert',
            reverse_score: false,
            band_min: 6,
            band_max: 12,
            band_label: 'Düşük',
            band_comment: 'İçe kapanık yapı'
          },
        ];
        break;
    }

    const ws = XLSX.utils.json_to_sheet(sample, { header: headers });
    const wb = XLSX.utils.book_new();
    XLSX.utils.book_append_sheet(wb, ws, 'Template');
    XLSX.writeFile(wb, `import-template-${importType}.xlsx`);
  };

  const columns: Record<string, { key: keyof ImportRow; label: string }[]> = {
    companies: [{ key: 'company_name', label: 'Şirket Adı' }],
    inventories: [{ key: 'company_name', label: 'Şirket' }, { key: 'inventory_title', label: 'Envanter' }],
    scales: [{ key: 'inventory_title', label: 'Envanter' }, { key: 'scale_name', label: 'Ölçek' }, { key: 'scale_order', label: 'Sıra' }],
    questions: [{ key: 'scale_name', label: 'Ölçek' }, { key: 'question_text', label: 'Soru' }, { key: 'question_order', label: 'Sıra' }, { key: 'question_type', label: 'Tip' }, { key: 'reverse_score', label: 'Ters' }],
    bands: [{ key: 'scale_name', label: 'Ölçek' }, { key: 'band_min', label: 'Min' }, { key: 'band_max', label: 'Max' }, { key: 'band_label', label: 'Etiket' }, { key: 'band_comment', label: 'Yorum' }],
    full: [
      { key: 'company_name', label: 'Şirket' },
      { key: 'inventory_title', label: 'Envanter' },
      { key: 'scale_name', label: 'Ölçek' },
      { key: 'scale_order', label: 'Ölçek Sıra' },
      { key: 'question_text', label: 'Soru' },
      { key: 'question_order', label: 'Soru Sıra' },
      { key: 'question_type', label: 'Tip' },
      { key: 'reverse_score', label: 'Ters' },
      { key: 'band_min', label: 'Bant Min' },
      { key: 'band_max', label: 'Bant Max' },
      { key: 'band_label', label: 'Bant Etiket' },
      { key: 'band_comment', label: 'Bant Yorum' },
    ],
  };

  const currentColumns = columns[importType] || columns.full;

  return (
    <div className="max-w-4xl mx-auto space-y-6">
      <div>
        <h1 className="text-2xl font-bold text-dark dark:text-light">CSV / Excel Toplu İçe Aktar</h1>
        <p className="text-gray-600 dark:text-gray-400 mt-1">Şirket, envanter, ölçek, soru ve puan bantlarını toplu yükleyin</p>
      </div>

      {/* Type Selector */}
      <Card>
        <CardTitle>İçe Aktarma Türü</CardTitle>
        <CardContent className="pt-4">
          <div className="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-6 gap-3">
            {[
              { value: 'companies', label: 'Şirketler' },
              { value: 'inventories', label: 'Envanterler' },
              { value: 'scales', label: 'Ölçekler' },
              { value: 'questions', label: 'Sorular' },
              { value: 'bands', label: 'Puan Bantları' },
              { value: 'full', label: 'Tümü (Zincir)' },
            ].map(opt => (
              <Button
                key={opt.value}
                variant={importType === opt.value ? 'primary' : 'outline'}
                className="w-full"
                onClick={() => { setImportType(opt.value as any); setStep('upload'); setPreviewData([]); setErrors([]); }}
              >
                {opt.label}
              </Button>
            ))}
          </div>
        </CardContent>
      </Card>

      {/* Step 1: Upload */}
      {step === 'upload' && (
        <Card>
          <CardTitle>Dosya Yükle</CardTitle>
          <CardContent className="pt-6 space-y-4">
            <div className="border-2 border-dashed border-border dark:border-border-dark rounded-xl p-8 text-center hover:border-primary dark:hover:border-primary transition-colors">
              <input
                id="import-file"
                type="file"
                accept=".xlsx,.csv"
                onChange={handleFileChange}
                className="hidden"
              />
              <label htmlFor="import-file" className="cursor-pointer">
                <svg className="w-12 h-12 mx-auto text-gray-400 dark:text-gray-500 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={1.5} d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12" />
                </svg>
                <p className="text-gray-600 dark:text-gray-400">Dosya seçmek için tıklayın veya sürükleyin</p>
                <p className="text-sm text-gray-500 dark:text-gray-500 mt-1">.xlsx veya .csv formatında</p>
              </label>
            </div>
            <Button variant="outline" onClick={downloadTemplate} className="w-full sm:w-auto">
              <svg className="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M4 16v1a3 3 0 003 3h10a3 3 0 003-3v-1m-4-4l-4 4m0 0l-4-4m4 4V4" />
              </svg>
              Bu Tür İçin Şablon İndir
            </Button>
          </CardContent>
        </Card>
      )}

      {/* Step 2: Preview */}
      {step === 'preview' && previewData.length > 0 && (
        <Card>
          <CardTitle className="flex items-center justify-between">
            Önizleme ({previewData.length} satır)
            <Button variant="ghost" size="sm" onClick={() => setStep('upload')}>
              <svg className="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M6 18L18 6M6 6l12 12" /></svg>
              Değiştir
            </Button>
          </CardTitle>
          <CardContent className="pt-4">
            {errors.length > 0 && (
              <div className="mb-4 p-3 bg-red-50 dark:bg-red-900/30 border border-red-200 dark:border-red-800 rounded-lg">
                <p className="text-red-700 dark:text-red-400 font-medium mb-2">Doğrulama Hataları ({errors.length}):</p>
                <ul className="text-red-600 dark:text-red-400 text-sm space-y-1 max-h-40 overflow-y-auto">
                  {errors.slice(0, 10).map((err, i) => <li key={i}>• {err}</li>)}
                  {errors.length > 10 && <li>... ve {errors.length - 10} hata daha</li>}
                </ul>
              </div>
            )}

            <div className="overflow-x-auto max-h-96">
              <table className="w-full text-sm">
                <thead className="sticky top-0 bg-surface/80 dark:bg-surface-dark/80 backdrop-blur-sm">
                  <tr className="text-left text-gray-500 dark:text-gray-400 border-b border-border dark:border-border-dark">
                    <th className="p-3 font-medium w-8">#</th>
                    {currentColumns.map(col => (
                      <th key={col.key} className="p-3 font-medium truncate max-w-xs">{col.label}</th>
                    ))}
                  </tr>
                </thead>
                <tbody>
                  {previewData.slice(0, 50).map((row, idx) => (
                    <tr key={idx} className="border-b border-border/50 dark:border-border-dark/50">
                      <td className="p-3 text-gray-500 dark:text-gray-400">{idx + 1}</td>
                      {currentColumns.map(col => (
                        <td key={col.key} className="p-3 text-gray-700 dark:text-gray-300 truncate max-w-xs">
                          {(row[col.key] as any) ?? ''}
                        </td>
                      ))}
                    </tr>
                  ))}
                  {previewData.length > 50 && (
                    <tr className="text-center text-gray-500 dark:text-gray-400">
                      <td colSpan={currentColumns.length + 1} className="py-4">... ve {previewData.length - 50} satır daha</td>
                    </tr>
                  )}
                </tbody>
              </table>
            </div>

            <div className="flex justify-end gap-3 pt-4">
              <Button variant="secondary" onClick={() => setStep('upload')}>Geri</Button>
              <Button onClick={handleImport} disabled={errors.length > 0 || loading}>
                {loading ? 'Kontrol Ediliyor...' : 'Doğrula ve İleri'}
              </Button>
            </div>
          </CardContent>
        </Card>
      )}

      {/* Step 3: Confirm */}
      {step === 'confirm' && (
        <Card>
          <CardTitle>Onayla ve İçe Aktar</CardTitle>
          <CardContent className="pt-6 space-y-4">
            <div className="p-4 bg-amber-50 dark:bg-amber-900/30 border border-amber-200 dark:border-amber-800 rounded-xl">
              <div className="flex items-start gap-3">
                <svg className="w-5 h-5 text-amber-600 dark:text-amber-400 mt-0.5 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
                </svg>
                <div>
                  <p className="font-medium text-amber-800 dark:text-amber-200">Bu işlem veritabanına yazacak</p>
                  <p className="text-sm text-amber-700 dark:text-amber-300 mt-1">{previewData.length} satır işlenecek. Mevcut kayıtlar (şirket adı, envanter başlığı, ölçek adı, soru metni, bant aralığı) atlanacak, yenileri eklenecek.</p>
                </div>
              </div>
            </div>

            {message && (
              <div className={`p-3 rounded-xl text-sm ${
                message.type === 'success'
                  ? 'bg-green-50 dark:bg-green-900/20 border border-green-200 dark:border-green-800 text-green-700 dark:text-green-300'
                  : 'bg-red-50 dark:bg-red-900/20 border border-red-200 dark:border-red-800 text-red-700 dark:text-red-300'
              }`}>
                {message.text}
              </div>
            )}

            <div className="flex justify-end gap-3">
              <Button variant="secondary" onClick={() => setStep('preview')}>Geri</Button>
              <Button onClick={executeImport} disabled={loading} className="bg-primary hover:bg-primary/90">
                {loading ? 'İçe Aktarılıyor...' : 'İçe Aktarıcıyı Çalıştır'}
              </Button>
            </div>
          </CardContent>
        </Card>
      )}

      {step === 'upload' && previewData.length === 0 && !file && (
        <Card>
          <CardTitle>Desteklenen Sütunlar</CardTitle>
          <CardContent className="pt-4">
            <p className="text-gray-600 dark:text-gray-400 mb-4">Seçilen tür için gerekli sütunlar:</p>
            <div className="grid grid-cols-1 md:grid-cols-2 gap-2 text-sm">
              {currentColumns.map(col => (
                <span key={col.key} className="px-3 py-1.5 bg-surface/50 dark:bg-surface-dark/50 rounded-lg text-gray-700 dark:text-gray-300">
                  {col.label} <span className="text-primary font-mono">({col.key})</span>
                </span>
              ))}
            </div>
          </CardContent>
        </Card>
      )}
    </div>
  );
}
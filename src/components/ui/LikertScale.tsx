import { useState } from 'react';
import type { LikertOption } from '../../types';

interface LikertScaleProps {
  value?: number;
  onChange: (value: number) => void;
  options?: LikertOption[];
  disabled?: boolean;
  name: string;
  reverseLabels?: boolean;
}

export function LikertScale({ value, onChange, options, disabled, name, reverseLabels }: LikertScaleProps) {
  const [hovered, setHovered] = useState<number | null>(null);

  const displayOptions = reverseLabels ? [...(options || []).reverse()] : (options || []);

  return (
    <div className="flex flex-col gap-4" role="radiogroup" aria-label={name}>
      {displayOptions.map((option) => {
        const isSelected = value === option.value;
        const isHovered = hovered === option.value;

        return (
          <label
            key={option.value}
            className={`relative flex items-center gap-4 p-4 rounded-xl border-2 transition-all duration-200 cursor-pointer ${
              isSelected
                ? 'border-primary bg-primary/5 dark:bg-primary/10'
                : isHovered
                ? 'border-primary/50 bg-primary/5 dark:bg-primary/10'
                : 'border-border dark:border-border-dark hover:border-primary/30 hover:bg-primary/5 dark:hover:bg-primary/10'
            } ${disabled ? 'opacity-50 cursor-not-allowed' : ''}`}
            onMouseEnter={() => !disabled && setHovered(option.value)}
            onMouseLeave={() => setHovered(null)}
          >
            <input
              type="radio"
              name={name}
              value={option.value}
              checked={isSelected}
              onChange={() => !disabled && onChange(option.value)}
              disabled={disabled}
              className="sr-only"
              aria-label={`${option.label} (${option.value}/5)`}
            />
            <div className={`flex-shrink-0 w-6 h-6 rounded-full border-2 flex items-center justify-center transition-all duration-200 ${
              isSelected
                ? 'border-primary bg-primary'
                : 'border-border dark:border-border-dark'
            }`}>
              {isSelected && (
                <div className="w-2.5 h-2.5 rounded-full bg-light dark:bg-dark" />
              )}
            </div>
            <div className="flex-1 text-left">
              <span className="font-medium text-dark dark:text-light">{option.label}</span>
              <div className="mt-0.5 flex items-center gap-2 text-xs text-gray-500 dark:text-gray-400">
                {Array.from({ length: 5 }, (_, i) => i + 1).map((num) => (
                  <span
                    key={num}
                    className={`w-6 text-center ${num === option.value ? 'font-bold text-primary' : ''}`}
                  >
                    {num}
                  </span>
                ))}
              </div>
            </div>
          </label>
        );
      })}
    </div>
  );
}
interface ProgressBarProps {
  value: number;
  max?: number;
  showLabel?: boolean;
  label?: string;
  className?: string;
  height?: 'sm' | 'md' | 'lg';
}

export function ProgressBar({ value, max = 100, showLabel = false, label, className = '', height = 'md' }: ProgressBarProps) {
  const percentage = Math.min(100, Math.max(0, (value / max) * 100));

  const heights = {
    sm: 'h-1.5',
    md: 'h-2',
    lg: 'h-3',
  };

  return (
    <div className={className} role="progressbar" aria-valuenow={value} aria-valuemin={0} aria-valuemax={max} aria-label={label}>
      <div className="flex items-center gap-2 mb-1">
        {label && <span className="text-sm font-medium text-dark dark:text-gray-300">{label}</span>}
        {showLabel && <span className="text-sm text-gray-500 dark:text-gray-400">{Math.round(percentage)}%</span>}
      </div>
      <div className={`progress-bar ${heights[height]}`}>
        <div
          className="progress-fill"
          style={{ width: `${percentage}%` }}
          role="presentation"
        />
      </div>
    </div>
  );
}
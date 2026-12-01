import { Label } from "@/components/ui/label";
import { cn } from "@/lib/utils";
import type { ChoiceOption } from "./founder-card-copy";

export interface ChoiceSkin {
  label: string;
  hint: string;
  leanOn: string;
  leanOff: string;
  leanHint: string;
  error: string;
}

/** One single-choice question of the founder card, as a row of buttons. */
export function FounderCardChoice<T extends string>({
  label,
  options,
  value,
  onChange,
  disabled,
  skin,
  helper,
  error,
}: {
  label: string;
  options: ChoiceOption<T>[];
  value: T | null;
  onChange: (value: T) => void;
  disabled: boolean;
  skin: ChoiceSkin;
  helper?: string;
  error?: string;
}) {
  return (
    <div className="space-y-2">
      <Label className={cn("text-sm font-medium", skin.label)}>{label}</Label>
      {helper && <p className={cn("text-xs", skin.hint)}>{helper}</p>}
      <div
        className={cn(
          "grid gap-2",
          options.length === 4 ? "grid-cols-2 sm:grid-cols-4" : "grid-cols-3"
        )}
      >
        {options.map((opt) => (
          <button
            key={opt.value}
            type="button"
            onClick={() => onChange(opt.value)}
            disabled={disabled}
            aria-pressed={value === opt.value}
            className={cn(
              "rounded-lg border px-3 py-3 text-left transition-colors",
              value === opt.value ? skin.leanOn : skin.leanOff,
              error && value === null && "border-red-500"
            )}
          >
            <span className="block text-sm font-semibold">{opt.label}</span>
            {opt.hint && (
              <span className={cn("mt-0.5 block text-xs", skin.leanHint)}>
                {opt.hint}
              </span>
            )}
          </button>
        ))}
      </div>
      {error && <p className={cn("text-xs", skin.error)}>{error}</p>}
    </div>
  );
}

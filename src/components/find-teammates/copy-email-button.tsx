"use client";

import { Check, Copy } from "lucide-react";
import { useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";

/** The person's email with a one-click copy. Reaching out happens by email. */
export function CopyEmailButton({ email }: { email: string }) {
  const [copied, setCopied] = useState(false);

  const copy = async () => {
    try {
      await navigator.clipboard.writeText(email);
      setCopied(true);
      toast.success("Email copied");
      setTimeout(() => setCopied(false), 2000);
    } catch {
      toast.error(
        "Couldn't copy the email — your browser blocked it. Select and copy it by hand."
      );
    }
  };

  return (
    <div className="flex min-w-0 items-center gap-1">
      <a
        href={`mailto:${email}`}
        className="text-muted-foreground hover:text-foreground truncate text-sm underline-offset-4 hover:underline"
      >
        {email}
      </a>
      <Button
        type="button"
        variant="ghost"
        size="icon"
        className="h-7 w-7 shrink-0"
        onClick={copy}
        aria-label={`Copy ${email}`}
      >
        {copied ? (
          <Check className="h-3.5 w-3.5" />
        ) : (
          <Copy className="h-3.5 w-3.5" />
        )}
      </Button>
    </div>
  );
}

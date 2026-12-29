import {
  ArrowUpRight,
  CheckCircle2,
  Eye,
  Loader2,
  Lock,
  Play,
} from "lucide-react";
import { Button } from "@/components/ui/button";
import {
  Tooltip,
  TooltipContent,
  TooltipProvider,
  TooltipTrigger,
} from "@/components/ui/tooltip";
import { TaskTableItem } from "@/types/team-journey";

interface RowActionsProps {
  task: TaskTableItem;
  isTeamMember: boolean;
  currentUserId?: string;
  /** Row whose start request is in flight; every Start is disabled meanwhile. */
  startingTaskId?: string | null;
  onStartTask?: (taskId: string) => void;
  onPreview: (task: TaskTableItem) => void;
  onOpen: (taskId: string) => void;
}

function PreviewButton({ onClick }: { onClick: () => void }) {
  return (
    <TooltipProvider>
      <Tooltip>
        <TooltipTrigger asChild>
          <Button
            variant="ghost"
            size="sm"
            className="text-muted-foreground hover:text-foreground h-8 w-8 p-0"
            onClick={onClick}
            aria-label="Preview task"
          >
            <Eye className="h-4 w-4" />
          </Button>
        </TooltipTrigger>
        <TooltipContent>
          <p>Preview task</p>
        </TooltipContent>
      </Tooltip>
    </TooltipProvider>
  );
}

function StartButton({
  label,
  onClick,
  starting,
  disabled,
}: {
  label: string;
  onClick: () => void;
  /** This row is being started. */
  starting: boolean;
  /** Some row is being started; one start at a time. */
  disabled: boolean;
}) {
  return (
    <Button size="sm" className="h-8" onClick={onClick} disabled={disabled}>
      {starting ? (
        <Loader2 className="h-3.5 w-3.5 animate-spin" />
      ) : (
        <Play className="h-3.5 w-3.5" />
      )}
      {label}
    </Button>
  );
}

/** "Open" for a task with a progress row; a spinner while the row is pending. */
function OpenButton({
  task,
  onOpen,
}: {
  task: TaskTableItem;
  onOpen: (taskId: string) => void;
}) {
  if (task.id.toString().startsWith("temp-")) {
    return (
      <Button variant="outline" size="sm" className="h-8 w-8 p-0" disabled>
        <Loader2 className="h-3.5 w-3.5 animate-spin" />
      </Button>
    );
  }
  return (
    <Button
      variant="outline"
      size="sm"
      className="group h-8"
      onClick={() => onOpen(task.id)}
    >
      Open
      <ArrowUpRight className="h-3.5 w-3.5 transition-transform group-hover:translate-x-0.5 group-hover:-translate-y-0.5" />
    </Button>
  );
}

/**
 * Right-hand actions for one row. The branching mirrors the original table:
 * never-started recurring, recurring available again, finished / cooling
 * down, then the general case (start if free, open if it has an owner).
 */
export function TaskRowActions({
  task,
  isTeamMember,
  currentUserId,
  startingTaskId,
  onStartTask,
  onPreview,
  onOpen,
}: RowActionsProps) {
  const startState = {
    starting: startingTaskId === task.id,
    disabled: startingTaskId != null,
  };
  // Locked phase (My Journey gate): preview stays, Start is visibly disabled.
  if (task.phaseLocked) {
    return (
      <>
        <PreviewButton onClick={() => onPreview(task)} />
        <TooltipProvider>
          <Tooltip>
            <TooltipTrigger asChild>
              <span tabIndex={0}>
                <Button size="sm" className="h-8" disabled aria-disabled>
                  <Lock className="h-3.5 w-3.5" />
                  Start
                </Button>
              </span>
            </TooltipTrigger>
            <TooltipContent>
              <p>
                {task.lockReason ??
                  "Locked. Finish 75% of the previous phase to open this one."}
              </p>
            </TooltipContent>
          </Tooltip>
        </TooltipProvider>
      </>
    );
  }

  const isNeverStartedRecurring =
    task.isRecurring &&
    task.status === "Not Started" &&
    !task.responsible &&
    task.recurringStatus === "never_completed" &&
    !task.hasActiveInstance;

  const isRecurringAvailableAgain =
    task.isRecurring &&
    !!task.nextAvailableAt &&
    new Date(task.nextAvailableAt) <= new Date();

  // Guests, and members while the tasks are still locked, only read: no
  // Start on any branch below.
  const canAct = isTeamMember && !!onStartTask;

  if (isNeverStartedRecurring && canAct) {
    return (
      <>
        <PreviewButton onClick={() => onPreview(task)} />
        <StartButton
          label="Start"
          onClick={() => onStartTask?.(task.id)}
          {...startState}
        />
      </>
    );
  }

  if (isRecurringAvailableAgain) {
    return (
      <>
        <PreviewButton onClick={() => onPreview(task)} />
        {canAct && (
          <StartButton
            label="Start again"
            onClick={() => onStartTask?.(task.id)}
            {...startState}
          />
        )}
        <OpenButton task={task} onOpen={onOpen} />
      </>
    );
  }

  if (
    task.status === "Finished" ||
    (task.isRecurring && task.status === "Cooldown")
  ) {
    return (
      <>
        {task.status === "Finished" && (
          <span className="flex items-center gap-1 text-xs font-medium text-green-600 dark:text-green-400">
            <CheckCircle2 className="h-3.5 w-3.5" />
            Done
          </span>
        )}
        <OpenButton task={task} onOpen={onOpen} />
      </>
    );
  }

  const canStart =
    isTeamMember &&
    task.isAvailable &&
    !task.responsible &&
    !!currentUserId &&
    !!onStartTask;

  if (canStart) {
    return (
      <>
        <PreviewButton onClick={() => onPreview(task)} />
        <StartButton
          label="Start"
          onClick={() => onStartTask!(task.id)}
          {...startState}
        />
      </>
    );
  }

  if (task.responsible) {
    return <OpenButton task={task} onOpen={onOpen} />;
  }

  // Nothing to start or open (a guest on another team's page, or tasks
  // still locked behind the client meetings): the brief is still readable,
  // as on My Journey.
  return <PreviewButton onClick={() => onPreview(task)} />;
}

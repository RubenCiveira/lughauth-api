<?php

declare(strict_types=1);

/*
 * Ownership of var/scheduler.pid by the scheduler worker (binary/scheduler_worker), checked on every
 * tick: there is one worker per installation. A worker whose file now names another live worker
 * was replaced (a new one was started without stopping it) and stops; one whose application folder
 * is gone stops too. With no owner, or a dead one, the worker takes the file again. Without
 * autoload: the worker stays a plain script.
 */

/**
 * Null to keep running, or why the worker has to stop.
 *
 * @param callable(int): bool $isAlive Whether that PID is another scheduler worker still running.
 */
function scheduler_worker_lease(string $pidFile, int $myPid, callable $isAlive): ?string
{
    if (!is_dir(dirname($pidFile))) {
        return 'the application folder is gone';
    }
    $raw = @file_get_contents($pidFile);
    $owner = ($raw !== false && ctype_digit(trim($raw))) ? (int) trim($raw) : 0;
    if ($owner === $myPid) {
        return null;
    }
    if ($owner > 0 && $isAlive($owner)) {
        return 'replaced by the worker PID=' . $owner;
    }
    @file_put_contents($pidFile, (string) $myPid);
    return null;
}

/**
 * Whether the PID is a running scheduler worker. With /proc its command line must name the worker,
 * so an unrelated process that got the PID again does not count; without it (macOS), only that the
 * process exists.
 */
function scheduler_worker_alive(int $pid): bool
{
    $cmdline = "/proc/{$pid}/cmdline";
    if (is_dir('/proc/self')) {
        $args = @file_get_contents($cmdline);
        return is_string($args) && str_contains($args, 'scheduler_worker');
    }
    if (function_exists('posix_kill')) {
        // EPERM (1): it exists, run by another user.
        return @posix_kill($pid, 0) || (function_exists('posix_get_last_error') && posix_get_last_error() === 1);
    }
    return false;
}

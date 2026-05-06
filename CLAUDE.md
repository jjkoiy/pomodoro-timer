# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project overview

A single-file Pomodoro (番茄钟) timer web app — open `pomodoro.html` in any browser to use it. No build step, no dependencies, no server required.

## How to run

- **Browser**: Open `pomodoro.html` directly in any browser.
- **Desktop window**: Double-click `start.bat` — launches the timer in a standalone Edge app window (no tabs, no address bar) via `msedge --app`.
- There is no test suite, build step, or dev server.

## Architecture

Everything lives in one file with three layers:

- **CSS (custom properties)** — Dark theme defined via `:root` variables (`--work`, `--break`, `--bg`, etc.). The circular progress ring is an SVG `<circle>` with `stroke-dasharray`/`stroke-dashoffset` for the countdown arc.
- **HTML** — Timer ring (SVG + text overlay), start/pause/reset buttons, work/break duration inputs, and a session counter.
- **JavaScript** — A `tick()` loop via `setInterval` at 1-second intervals. On timer expiry, it swaps between work and break modes, increments the session counter, triggers a browser `Notification`, and plays a short ascending (work→break) or descending (break→work) chime via the Web Audio API.

**Key variables:** `isWork` (current mode), `isRunning` (timer state), `sessions` (completed count), `workSeconds`/`breakSeconds` (configured durations), `currentSeconds`/`totalSeconds` (countdown state).

**Customizing:** Edit the `:root` CSS variables to change the color scheme. Default work/break durations are 25/5 minutes, adjustable in the UI and persisted only for the current session.

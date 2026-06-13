# Calories

A Garmin Connect IQ widget for tracking daily calorie intake.

## Supported devices

- Forerunner 255
- Vivoactive 5

## Features

- Set a daily calorie limit
- 2-step food entry: enter kcal/100g, then grams — calories calculated automatically
- Undo last entry
- Visual progress gauge and percentage display
- Auto-resets at midnight
- Glance view with progress bar

## Controls

### Forerunner 255 (buttons)
| Button | Action |
|--------|--------|
| SELECT | Add food (open entry) |
| UP | Add food (open entry) |
| DOWN | Undo last entry |
| MENU (hold UP) | Set daily limit |

### Vivoactive 5 (touch)
| Zone | Action |
|------|--------|
| Top 20% | Add food |
| Middle | Add food |
| Bottom-left | Add food |
| Bottom-right | Set daily limit |
| Bottom 20% | Undo last entry |
| Hold | Set daily limit |

### Food entry (both devices)
**Step 1 – kcal per 100g**
| FR255 button / VA5 touch | Action |
|--------------------------|--------|
| UP / right half | +25 kcal/100g |
| DOWN / left half | −25 kcal/100g |
| SELECT / bottom button | Next |

**Step 2 – grams**
| FR255 button / VA5 touch | Action |
|--------------------------|--------|
| UP / right half | +25 g |
| DOWN / left half | −25 g |
| SELECT / bottom button | Add (confirms entry) |

## Installation

1. Connect your Garmin watch via USB
2. Copy the `.prg` file to `GARMIN/GARMIN/APPS/` on the watch
3. Safely eject and disconnect
4. The widget appears in the widget loop (swipe UP from the watch face)

## Build

Requires [Garmin Connect IQ SDK](https://developer.garmin.com/connect-iq/sdk/).

```bash
monkeyc -f monkey.jungle -o bin/Calories_fr255.prg -y <developer_key> -d fr255
monkeyc -f monkey.jungle -o bin/Calories_va5.prg   -y <developer_key> -d vivoactive5
```

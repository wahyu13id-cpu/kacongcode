import { createSignal } from "solid-js"
import { useKacongcode } from "../context/kacongcode"
import { useTheme } from "../context/theme"
import { useDialog } from "../ui/dialog"
import { DialogKacongcodeSettings } from "./dialog-kacongcode-settings"

/** Cells reserved at the right end of the horizontal tab strip. */
export const KACONGCODE_BUTTON_WIDTH = 4

export function KacongcodeButton() {
  const kacongcode = useKacongcode()
  const dialog = useDialog()
  const theme = useTheme()
  const [hovered, setHovered] = createSignal(false)
  const warning = () => kacongcode.missing() > 0

  return (
    <text
      width={KACONGCODE_BUTTON_WIDTH}
      flexShrink={0}
      fg={warning() ? theme.text.feedback.warning.base : hovered() ? theme.text.base : theme.text.muted}
      bg={hovered() ? theme.background.action.primary.hovered : undefined}
      selectable={false}
      onMouseOver={() => setHovered(true)}
      onMouseOut={() => setHovered(false)}
      onMouseUp={(event) => {
        event.preventDefault()
        event.stopPropagation()
        dialog.replace(() => <DialogKacongcodeSettings />)
      }}
    >
      {warning() ? " ⚙! " : " ⚙  "}
    </text>
  )
}

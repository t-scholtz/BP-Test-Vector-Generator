
#Note to future self, for MSP430 need todo check for over flow/multipy lines
#mfuture problem

def parse_dump(self, text: str) -> List[Line]:
        """
        Parse an entire objdump listing and return an ordered list of Lines.

        Tracks the current label so every instruction line carries a
        `parent_label` indicating which function it belongs to.

        This default implementation is generic and should work for most
        architectures that implement `parse_line` correctly.
        """
        lines: List[Line] = []
        current_label: Optional[str] = None

        for raw in text.splitlines():
            parsed = self.parse_line(raw, parent_label=current_label)
            if parsed.is_label:
                current_label = parsed.label
            lines.append(parsed)

        return lines
<script lang="ts">
	import { Dialog as SheetPrimitive } from "bits-ui";

	type $$Props = SheetPrimitive.PortalProps;

	let {
		children,
		...restProps
	}: $$Props = $props();
</script>

<SheetPrimitive.Portal {...restProps}>
	{@render children?.()}
</SheetPrimitive.Portal>

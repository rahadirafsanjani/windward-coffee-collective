<script lang="ts">
	import { Dialog as SheetPrimitive } from "bits-ui";

	type $$Props = {
		open?: boolean;
		onOpenChange?: (open: boolean) => void;
		children?: any;
	};

	let {
		children,
		...restProps
	}: $$Props = $props();
</script>

<SheetPrimitive.Root {...restProps}>
	{@render children?.()}
</SheetPrimitive.Root>

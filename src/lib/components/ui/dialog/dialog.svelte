<script lang="ts">
	import { Dialog as DialogPrimitive } from "bits-ui";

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

<DialogPrimitive.Root {...restProps}>
	{@render children?.()}
</DialogPrimitive.Root>

<script lang="ts">
	import { Tabs as TabsPrimitive } from "bits-ui";
	import { cn } from "$lib/utils.js";

	type $$Props = {
		value?: string;
		onValueChange?: (value: string) => void;
		children?: any;
		class?: string;
	};

	let {
		children,
		class: className,
		...restProps
	}: $$Props = $props();
</script>

<TabsPrimitive.Root class={cn(className)} {...restProps}>
	{@render children?.()}
</TabsPrimitive.Root>

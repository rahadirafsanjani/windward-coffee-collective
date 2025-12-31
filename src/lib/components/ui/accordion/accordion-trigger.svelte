<script lang="ts">
	import { Accordion as AccordionPrimitive } from "bits-ui";
	import { ChevronDown } from "lucide-svelte";
	import { cn } from "$lib/utils.js";

	type $$Props = AccordionPrimitive.TriggerProps & {
		level?: 1 | 2 | 3 | 4 | 5 | 6;
	};

	let {
		class: className,
		children,
		level = 3,
		...restProps
	}: $$Props = $props();
</script>

<AccordionPrimitive.Header level={level} class="flex">
	<AccordionPrimitive.Trigger
		class={cn(
			"flex flex-1 items-center justify-between py-4 text-sm font-medium transition-all hover:underline [&[data-state=open]>svg]:rotate-180",
			className
		)}
		{...restProps}
	>
		{@render children?.()}
		<ChevronDown
			class="h-4 w-4 shrink-0 text-muted-foreground transition-transform duration-200"
		/>
	</AccordionPrimitive.Trigger>
</AccordionPrimitive.Header>

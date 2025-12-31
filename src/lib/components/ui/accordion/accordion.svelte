<script lang="ts">
	import { Accordion as AccordionPrimitive } from "bits-ui";
	import { cn } from "$lib/utils.js";
	import type { Snippet } from "svelte";

	type $$Props = {
		children?: Snippet;
		class?: string;
		type?: "single" | "multiple";
		value?: string;
		onValueChange?: (value: string | undefined) => void;
	};

	let {
		children,
		class: className,
		type = "single",
		...restProps
	}: $$Props = $props();
</script>

{#if type === "single"}
	<AccordionPrimitive.Root type="single" class={cn(className)} {...restProps}>
		{@render children?.()}
	</AccordionPrimitive.Root>
{:else}
	<AccordionPrimitive.Root type="multiple" class={cn(className)}>
		{@render children?.()}
	</AccordionPrimitive.Root>
{/if}

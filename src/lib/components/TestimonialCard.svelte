<script lang="ts">
    import * as Card from "$lib/components/ui/card";
    import { Quote } from "lucide-svelte";

    let { testimonial } = $props();
</script>

<Card.Root>
    <Card.Header>
        <Quote class="h-8 w-8 text-muted-foreground/50" />
    </Card.Header>
    <Card.Content>
        <p class="text-lg font-medium leading-relaxed">
            "{testimonial.text}"
        </p>
    </Card.Content>
    <Card.Footer>
        <p class="text-sm text-muted-foreground font-semibold">
            - {testimonial.author}
        </p>
    </Card.Footer>
</Card.Root>

<script lang="ts">
    import { Button } from "$lib/components/ui/button";
    import * as Card from "$lib/components/ui/card";
    import * as Dialog from "$lib/components/ui/dialog";
    import { ShoppingCart, Info } from "lucide-svelte";

    let { product } = $props();
    let dialogOpen = $state(false);
</script>

<div
    class="product-card group cursor-pointer"
    onclick={() => (dialogOpen = true)}
>
    <div class="relative aspect-square overflow-hidden bg-muted/30">
        <img
            src={product.image}
            alt={product.name}
            class="product-image transition-transform duration-500 group-hover:scale-105"
        />
        {#if product.isBestSeller}
            <span
                class="absolute top-3 right-3 bg-primary text-primary-foreground text-xs px-3 py-1 rounded-sm font-medium"
            >
                Featured
            </span>
        {/if}
    </div>
    <div class="p-4">
        <h3 class="font-medium text-base mb-2">{product.name}</h3>
        <div class="flex items-center justify-between">
            <span class="text-muted-foreground text-sm"
                >${product.price.toFixed(2)}</span
            >
            <button
                class="text-sm font-medium underline underline-offset-4 hover:text-foreground/60 transition-colors"
                type="button"
                onclick={(e) => {
                    e.stopPropagation();
                    dialogOpen = true;
                }}
            >
                View Details
            </button>
        </div>
    </div>
</div>

<Dialog.Root
    open={dialogOpen}
    onOpenChange={(open: boolean) => (dialogOpen = open)}
>
    <Dialog.Content class="max-w-2xl">
        <Dialog.Header>
            <Dialog.Title>{product.name}</Dialog.Title>
            <Dialog.Description>Product Details</Dialog.Description>
        </Dialog.Header>
        <div class="grid gap-4 py-4">
            <div class="aspect-video relative rounded-lg overflow-hidden">
                <img
                    src={product.image}
                    alt={product.name}
                    class="h-full w-full object-cover"
                />
            </div>
            <div class="grid gap-2">
                <div class="flex items-center justify-between">
                    <span class="text-2xl font-bold"
                        >${product.price.toFixed(2)}</span
                    >
                    {#if product.isBestSeller}
                        <span
                            class="bg-primary text-primary-foreground text-xs px-3 py-1 rounded-full"
                        >
                            Best Seller
                        </span>
                    {/if}
                </div>
                <p class="text-muted-foreground">
                    Experience the rich and aromatic flavors of {product.name}.
                    Perfect for any time of day, this premium blend offers a
                    smooth and satisfying coffee experience that will delight
                    your senses.
                </p>
                <div class="grid grid-cols-2 gap-4 pt-4 border-t">
                    <div>
                        <h4 class="font-semibold mb-1">Origin</h4>
                        <p class="text-sm text-muted-foreground">
                            Premium Selection
                        </p>
                    </div>
                    <div>
                        <h4 class="font-semibold mb-1">Roast Level</h4>
                        <p class="text-sm text-muted-foreground">Medium</p>
                    </div>
                </div>
            </div>
        </div>
        <Dialog.Footer>
            <Button class="w-full" size="lg">
                <ShoppingCart class="h-4 w-4 mr-2" />
                Add to Cart - ${product.price.toFixed(2)}
            </Button>
        </Dialog.Footer>
    </Dialog.Content>
</Dialog.Root>

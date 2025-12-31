<script lang="ts">
    import Header from "$lib/components/Header.svelte";
    import Footer from "$lib/components/Footer.svelte";
    import ProductCard from "$lib/components/ProductCard.svelte";
    import * as Tabs from "$lib/components/ui/tabs";
    import data from "$lib/data.json" with { type: "json" };

    const products = data.products;
    const bestSellers = products.filter(p => p.isBestSeller);
    
    let activeTab = $state("all");
    
    const displayProducts = $derived(
        activeTab === "all" ? products : 
        activeTab === "bestsellers" ? bestSellers : 
        products
    );
</script>

<Header />

<main class="flex-1 py-16 md:py-24">
    <div class="container">
        <h1
            class="mb-8 text-center text-3xl font-bold tracking-tighter sm:text-4xl md:text-5xl"
        >
            All Products
        </h1>
        
        <Tabs.Root value={activeTab} onValueChange={(val: string) => activeTab = val} class="w-full">
            <Tabs.List class="grid w-full max-w-md mx-auto grid-cols-2 mb-12">
                <Tabs.Trigger value="all">
                    All Products ({products.length})
                </Tabs.Trigger>
                <Tabs.Trigger value="bestsellers">
                    Best Sellers ({bestSellers.length})
                </Tabs.Trigger>
            </Tabs.List>
            
            <Tabs.Content value="all">
                <div class="grid gap-6 sm:grid-cols-2 lg:grid-cols-4">
                    {#each products as product (product.id)}
                        <ProductCard {product} />
                    {/each}
                </div>
            </Tabs.Content>
            
            <Tabs.Content value="bestsellers">
                <div class="grid gap-6 sm:grid-cols-2 lg:grid-cols-4">
                    {#each bestSellers as product (product.id)}
                        <ProductCard {product} />
                    {/each}
                </div>
            </Tabs.Content>
        </Tabs.Root>
    </div>
</main>

<Footer />

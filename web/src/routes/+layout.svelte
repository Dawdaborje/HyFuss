<script lang="ts">
	import type { Path } from '$app/types';
	import { resolve } from '$app/paths';
	import { page } from '$app/state';
	import { locales, localizeHref } from '#lib/paraglide/runtime.js';
	import './layout.css';
	import "carbon-components-svelte/css/all.css";
	import favicon from '#lib/assets/favicon.svg';
	import type { LayoutProps } from './$types';

	import { Theme } from "carbon-components-svelte";

    let theme = $state("g100"); // "white" | "g10" | "g80" | "g90" | "g100"

	let { children }: LayoutProps = $props();
</script>

<Theme bind:theme />

<svelte:head>
	<link rel="icon" href={favicon} />
	<title>HyFuss</title>
</svelte:head>

{@render children()}

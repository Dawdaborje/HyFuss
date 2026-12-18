<script lang="ts">
  import {
    Content,
    Header,
    HeaderNav,
    HeaderNavItem,
    HeaderSideNavItems,
    SideNav,
    SideNavItems,
    SideNavLink,
    SkipToContent,
  } from "carbon-components-svelte";
  import Launch from "carbon-icons-svelte/lib/Launch.svelte";

  let {children, projectUuid} = $props();
  let isSideNavOpen = $state(false);

  const sideBarItems: {ref: string, label: string}[] = [
    {
      ref: `/projects/${projectUuid}/metrics`,
      label: "Dashboard Metrics"
    },
  ]
</script>

<Header companyName="IBM" platformName="Cloud" bind:isSideNavOpen>
  <svelte:fragment slot="skipToContent"><SkipToContent /></svelte:fragment>
  <HeaderNav>
    <HeaderNavItem href="/catalog" text="Catalog" />
    <HeaderNavItem href="/resources" text="Resource list" />
    <HeaderNavItem
      href="https://cloud.ibm.com/docs"
      target="_blank"
      text="Docs"
      icon={Launch}
    />
    <HeaderNavItem
      href="https://cloud.ibm.com/status"
      target="_blank"
      text="Status"
      icon={Launch}
    />
  </HeaderNav>
</Header>

<SideNav bind:isOpen={isSideNavOpen}>
  <SideNavItems>
    <HeaderSideNavItems hasDivider>
      <HeaderNavItem href="/catalog" text="Catalog" />
      <HeaderNavItem href="/resources" text="Resource list" />
      <HeaderNavItem
        href="https://cloud.ibm.com/docs"
        target="_blank"
        text="Docs"
        icon={Launch}
      />
      <HeaderNavItem
        href="https://cloud.ibm.com/status"
        target="_blank"
        text="Status"
        icon={Launch}
      />
    </HeaderSideNavItems>
    {#each sideBarItems as item }
        <SideNavLink href={item.ref} text={item.label} isSelected />
    {/each}
  </SideNavItems>
</SideNav>

<Content>
  {@render children()}
</Content>

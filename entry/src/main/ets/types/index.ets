export interface TabListItem {
  label: string
  icon: ResourceStr
  selectedIcon: ResourceStr
  component: WrappedBuilder<[]>
}
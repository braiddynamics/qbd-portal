import React from 'react';
import {useLocation} from '@docusaurus/router';
import Toggle from '@theme-original/Navbar/ColorModeToggle';
import type {Props} from '@theme/Navbar/ColorModeToggle';

// Applies to both the desktop bar and the mobile drawer.
export default function ReadingThemeToggle(props: Props) {
  const {pathname} = useLocation();
  if (/^\/spectrum\/?$/.test(pathname)) return null;
  return <Toggle {...props} />;
}

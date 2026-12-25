import type { NextConfig } from 'next';
import withPWA from 'next-pwa';

const config: NextConfig = {
  poweredByHeader: false,
};

const pwaConfig = withPWA({
  dest: 'public',
  register: true,
  skipWaiting: true,
  disable: process.env.NODE_ENV === 'development',
});

export default pwaConfig(config);

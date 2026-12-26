import type { NextConfig } from 'next';

const config: NextConfig = {
  poweredByHeader: false,
  eslint: {
    ignoreDuringBuilds: true,
  },
  typescript: {
    ignoreBuildErrors: false,
  },
  // Clean deployment - v2
};

export default config;

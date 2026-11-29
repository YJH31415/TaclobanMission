import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  output: "export",
  basePath: "/TaclobanMission",
  assetPrefix: "/TaclobanMission/",
  images: { unoptimized: true },
  trailingSlash: true
};

export default nextConfig;

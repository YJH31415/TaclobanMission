import type { Metadata, Viewport } from "next";
import "./globals.css";
export const metadata: Metadata = { title: "TACLOBAN MISSION", description: "함께 준비하고, 함께 떠나는 타클로반 선교" };
export const viewport: Viewport = { width: "device-width", initialScale: 1, themeColor: "#2A5A3B" };
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) { return <html lang="ko"><body>{children}</body></html>; }

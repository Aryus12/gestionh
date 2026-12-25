import type {Metadata} from "next";import "./globals.css";import {AuthProvider} from "@/components/AuthProvider";
export const metadata:Metadata={title:"H & H Gestion",description:"Logiciel de gestion commerciale et de boutique"};
export default function RootLayout({children}:{children:React.ReactNode}){return <html lang="fr"><body><AuthProvider>{children}</AuthProvider></body></html>}
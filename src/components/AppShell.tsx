 'use client';
import Link from "next/link";import {usePathname,useRouter} from "next/navigation";import {useState} from "react";
import {LayoutDashboard,Package,Tags,ShoppingCart,Users,Truck,ArrowDownToLine,ArrowUpFromLine,Wallet,ChartNoAxesCombined,ClipboardList,Settings,Menu,X,LogOut,Store} from "lucide-react";
import {useAuth} from "./AuthProvider";import {roleNames} from "@/lib/types";
const groups=[
 {title:"PILOTAGE",items:[["/dashboard","Vue d'ensemble",LayoutDashboard]]},
 {title:"GESTION COMMERCIALE",items:[["/produits","Produits",Package],["/categories","Catégories",Tags],["/ventes","Ventes & caisse",ShoppingCart],["/clients","Clients",Users],["/fournisseurs","Fournisseurs",Truck]]},
 {title:"STOCK",items:[["/entrees-stock","Entrées de stock",ArrowDownToLine],["/sorties-stock","Sorties de stock",ArrowUpFromLine]]},
 {title:"FINANCES",items:[["/depenses","Dépenses",Wallet],["/finances","Finances",ChartNoAxesCombined],["/rapports","Rapports",ClipboardList]]},
 {title:"ADMINISTRATION",items:[["/journal","Journal d'activité",ClipboardList],["/parametres","Paramètres boutique",Settings]]}
] as const;
export default function AppShell({children}:{children:React.ReactNode}){
 const path=usePathname(),router=useRouter(),[open,setOpen]=useState(false);const {profile,session,loading}=useAuth();
 if(loading)return <div className="loading-screen">Chargement de votre espace…</div>;
 if(!session){router.replace("/login");return <div className="loading-screen">Redirection…</div>}
 if(!profile)return <div className="loading-screen">Profil introuvable. Contactez l'administrateur.</div>;
 const logout=async()=>{const {createClient}=await import("@/lib/supabase/client");await createClient().auth.signOut();router.replace("/login")};
 return <div className="app-shell">
  <aside className={`sidebar ${open?"sidebar-open":""}`}>
   <div className="brand"><div className="brand-mark"><Store size={19}/></div><div>H & H <span>GESTION</span></div><button className="close-menu" onClick={()=>setOpen(false)}><X/></button></div>
   <div className="store-label">ESPACE DE GESTION</div>
   <nav>{groups.map(g=><section className="nav-group" key={g.title}><div className="nav-caption">{g.title}</div>{g.items.map(([href,label,Icon])=><Link onClick={()=>setOpen(false)} href={href} key={href} className={`nav-item ${path===href?"selected":""}`}><Icon size={17}/><span>{label}</span></Link>)}</section>)}</nav>
   <div className="sidebar-bottom"><div className="user-mini"><div className="avatar">{(profile.full_name||session.user.email||"U").slice(0,1).toUpperCase()}</div><div className="user-mini-text"><strong>{profile.full_name||session.user.email}</strong><span>{roleNames.admin}</span></div></div><button className="logout-btn" onClick={logout}><LogOut size={16}/> Déconnexion</button></div>
  </aside>
  {open&&<button className="mobile-backdrop" onClick={()=>setOpen(false)} aria-label="Fermer le menu"/>}
  <main className="main-area"><header className="topbar"><button className="menu-toggle" onClick={()=>setOpen(!open)} aria-label="Ouvrir le menu"><Menu/></button><div className="topbar-title">H & H Gestion <span>/</span> Espace professionnel</div><div className="topbar-right"><span className="status-dot"/> Connecté <span className="topbar-role">{roleNames.admin}</span></div></header>{children}</main>
 </div>
}

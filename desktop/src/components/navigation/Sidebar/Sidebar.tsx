import { NavLink } from "react-router-dom";

export default function Sidebar() {


const menuItems = [
{
name:"Dashboard",
path:"/",
icon:"▣"
},
{
name:"Studio",
path:"/studio",
icon:"◉"
},
{
name:"Bookings",
path:"/bookings",
icon:"▤"
},
{
name:"Clients",
path:"/clients",
icon:"◎"
},
{
name:"Companies",
path:"/companies",
icon:"▥"
},
{
name:"Projects",
path:"/projects",
icon:"◫"
},
{
name:"Equipment",
path:"/equipment",
icon:"◈"
},
{
name:"Invoices",
path:"/invoices",
icon:"▱"
},
{
name:"Payments",
path:"/payments",
icon:"$"
},
{
name:"Expenses",
path:"/expenses",
icon:"−"
},
{
name:"Reports",
path:"/reports",
icon:"◌"
},
{
name:"Settings",
path:"/settings",
icon:"⚙"
}

];


return (

<aside className="sidebar">


<div className="sidebar-logo">

<span>N</span>
NEXUS

</div>


<div className="sidebar-section">
MAIN
</div>


<nav>

{
menuItems.map(item=>(

<NavLink
key={item.path}
to={item.path}
className={({isActive})=>
isActive
?"sidebar-link active"
:"sidebar-link"
}
>


<span>
{item.icon}
</span>

{item.name}


</NavLink>

))
}

</nav>


</aside>

);

}
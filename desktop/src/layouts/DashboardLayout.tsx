import Sidebar from "../components/navigation/Sidebar/Sidebar";
import Navbar from "../components/navigation/Navbar/Navbar";
import { Outlet } from "react-router-dom";

export default function DashboardLayout() {
  return (
    <div className="dashboard-layout">
      <Sidebar />

      <div className="main-content">
        <Navbar />

        <main>
          <Outlet />
        </main>
      </div>
    </div>
  );
}
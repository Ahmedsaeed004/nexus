import {
  BrowserRouter,
  Routes,
  Route,
} from "react-router-dom";


import DashboardLayout from "../layouts/DashboardLayout";


import Dashboard from "../pages/dashboard/Dashboard";
import Studio from "../pages/studio/Studio";
import Bookings from "../pages/bookings/Bookings";
import Clients from "../pages/clients/Clients";
import Companies from "../pages/companies/Companies";
import Projects from "../pages/projects/Projects";
import Equipment from "../pages/equipment/Equipment";
import Invoices from "../pages/invoices/Invoices";
import Payments from "../pages/payments/Payments";
import Expenses from "../pages/expenses/Expenses";
import Reports from "../pages/reports/Reports";
import Settings from "../pages/settings/Settings";


export default function AppRouter() {

  return (

    <BrowserRouter>

      <Routes>


        <Route
          path="/"
          element={<DashboardLayout />}
        >

          <Route
            index
            element={<Dashboard />}
          />


          <Route
            path="studio"
            element={<Studio />}
          />


          <Route
            path="bookings"
            element={<Bookings />}
          />


          <Route
            path="clients"
            element={<Clients />}
          />


          <Route
            path="companies"
            element={<Companies />}
          />


          <Route
            path="projects"
            element={<Projects />}
          />


          <Route
            path="equipment"
            element={<Equipment />}
          />


          <Route
            path="invoices"
            element={<Invoices />}
          />


          <Route
            path="payments"
            element={<Payments />}
          />


          <Route
            path="expenses"
            element={<Expenses />}
          />


          <Route
            path="reports"
            element={<Reports />}
          />


          <Route
            path="settings"
            element={<Settings />}
          />


        </Route>


      </Routes>

    </BrowserRouter>

  );
}
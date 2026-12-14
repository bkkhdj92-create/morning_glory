import { Routes } from '@angular/router';
import { authGuard } from './core/guards/auth.guard';
import { adminGuard } from './core/guards/admin.guard';
import { LandingComponent } from './features/landing/landing.component';
import { AuthComponent } from './features/auth/auth.component';
import { ClientLayoutComponent } from './features/client/client-layout.component';
import { ClientDashboardComponent } from './features/client/dashboard/client-dashboard.component';
import { ClientDevicesComponent } from './features/client/devices/client-devices.component';
import { ClientCatalogComponent } from './features/client/catalog/client-catalog.component';
import { WaterReportsComponent } from './features/client/water-reports/water-reports.component';
import { ClientGardenersComponent } from './features/client/gardeners/client-gardeners.component';
import { ClientAssistantComponent } from './features/client/assistant/client-assistant.component';
import { AdminLayoutComponent } from './features/admin/admin-layout.component';
import { AdminOverviewComponent } from './features/admin/overview/admin-overview.component';
import { AdminRequestsComponent } from './features/admin/requests/admin-requests.component';
import { AdminCatalogComponent } from './features/admin/catalog/admin-catalog.component';
import { AdminIotFleetComponent } from './features/admin/iot-fleet/admin-iot-fleet.component';
import { AdminUsersComponent } from './features/admin/users/admin-users.component';

export const routes: Routes = [
  { path: '', component: LandingComponent },
  { path: 'auth', component: AuthComponent },
  {
    path: 'app',
    component: ClientLayoutComponent,
    canActivate: [authGuard],
    children: [
      { path: '', redirectTo: 'dashboard', pathMatch: 'full' },
      { path: 'dashboard', component: ClientDashboardComponent },
      { path: 'devices', component: ClientDevicesComponent },
      { path: 'catalog', component: ClientCatalogComponent },
      { path: 'water-reports', component: WaterReportsComponent },
      { path: 'gardeners', component: ClientGardenersComponent },
      { path: 'assistant', component: ClientAssistantComponent }
    ]
  },
  {
    path: 'admin',
    component: AdminLayoutComponent,
    canActivate: [adminGuard],
    children: [
      { path: '', redirectTo: 'overview', pathMatch: 'full' },
      { path: 'overview', component: AdminOverviewComponent },
      { path: 'requests', component: AdminRequestsComponent },
      { path: 'catalog', component: AdminCatalogComponent },
      { path: 'iot-fleet', component: AdminIotFleetComponent },
      { path: 'users', component: AdminUsersComponent }
    ]
  },
  { path: '**', redirectTo: '' }
];

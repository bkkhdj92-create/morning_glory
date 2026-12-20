import { Routes } from '@angular/router';
import { authGuard } from './core/guards/auth.guard';
import { adminGuard } from './core/guards/admin.guard';
import { LandingComponent } from './features/landing/landing.component';
import { AuthComponent } from './features/auth/auth.component';
import { ClientLayoutComponent } from './features/client/client-layout.component';
import { ClientDashboardComponent } from './features/client/dashboard/client-dashboard.component';
import { MyGardenComponent } from './features/client/my-garden/my-garden.component';
import { Design3dComponent } from './features/client/design-3d/design-3d.component';
import { ClientDevicesComponent } from './features/client/devices/client-devices.component';
import { ClientCatalogComponent } from './features/client/catalog/client-catalog.component';
import { PlantAnalysisComponent } from './features/client/plant-analysis/plant-analysis.component';
import { WaterReportsComponent } from './features/client/water-reports/water-reports.component';
import { ClientGardenersComponent } from './features/client/gardeners/client-gardeners.component';
import { B2bSpaceComponent } from './features/client/b2b/b2b-space.component';
import { ClientAssistantComponent } from './features/client/assistant/client-assistant.component';
import { AdminLayoutComponent } from './features/admin/admin-layout.component';
import { AdminOverviewComponent } from './features/admin/overview/admin-overview.component';
import { AdminRequestsComponent } from './features/admin/requests/admin-requests.component';
import { AdminCatalogComponent } from './features/admin/catalog/admin-catalog.component';
import { AdminDiseasesComponent } from './features/admin/diseases/admin-diseases.component';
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
      { path: 'my-garden', component: MyGardenComponent },
      { path: 'design-3d', component: Design3dComponent },
      { path: 'devices', component: ClientDevicesComponent },
      { path: 'catalog', component: ClientCatalogComponent },
      { path: 'analysis', component: PlantAnalysisComponent },
      { path: 'water-reports', component: WaterReportsComponent },
      { path: 'gardeners', component: ClientGardenersComponent },
      { path: 'b2b', component: B2bSpaceComponent },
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
      { path: 'diseases', component: AdminDiseasesComponent },
      { path: 'iot-fleet', component: AdminIotFleetComponent },
      { path: 'users', component: AdminUsersComponent }
    ]
  },
  { path: '**', redirectTo: '' }
];

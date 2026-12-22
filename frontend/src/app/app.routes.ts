import { Routes } from '@angular/router';
import { b2cGuard } from './core/guards/b2c.guard';
import { b2bGuard } from './core/guards/b2b.guard';
import { adminGuard } from './core/guards/admin.guard';
import { LandingComponent } from './features/landing/landing.component';
import { AuthComponent } from './features/auth/auth.component';
import { PublicLayoutComponent } from './features/public/public-layout.component';
import { ClientLayoutComponent } from './features/client/client-layout.component';
import { ClientDashboardComponent } from './features/client/dashboard/client-dashboard.component';
import { MyGardenComponent } from './features/client/my-garden/my-garden.component';
import { ClientDevicesComponent } from './features/client/devices/client-devices.component';
import { ClientCatalogComponent } from './features/client/catalog/client-catalog.component';
import { RegionsComponent } from './features/regions/regions.component';
import { PlantAnalysisComponent } from './features/client/plant-analysis/plant-analysis.component';
import { WaterReportsComponent } from './features/client/water-reports/water-reports.component';
import { ClientGardenersComponent } from './features/client/gardeners/client-gardeners.component';
import { ClientAssistantComponent } from './features/client/assistant/client-assistant.component';
import { ClientNotificationsComponent } from './features/client/notifications/client-notifications.component';
import { B2bLayoutComponent } from './features/b2b/b2b-layout.component';
import { B2bDashboardComponent } from './features/b2b/b2b-dashboard.component';
import { B2bProfileComponent } from './features/b2b/b2b-profile.component';
import { B2bServicesComponent } from './features/b2b/b2b-services.component';
import { B2bRequestsComponent } from './features/b2b/b2b-requests.component';
import { AdminLayoutComponent } from './features/admin/admin-layout.component';
import { AdminOverviewComponent } from './features/admin/overview/admin-overview.component';
import { AdminRequestsComponent } from './features/admin/requests/admin-requests.component';
import { AdminServicesComponent } from './features/admin/services/admin-services.component';
import { AdminCatalogComponent } from './features/admin/catalog/admin-catalog.component';
import { AdminDiseasesComponent } from './features/admin/diseases/admin-diseases.component';
import { AdminIotFleetComponent } from './features/admin/iot-fleet/admin-iot-fleet.component';
import { AdminUsersComponent } from './features/admin/users/admin-users.component';
import { UserProfileComponent } from './shared/components/user-profile/user-profile.component';

export const routes: Routes = [
  // Public Space
  { path: '', component: LandingComponent },
  { path: 'auth', component: AuthComponent },
  {
    path: 'catalog',
    component: PublicLayoutComponent,
    children: [{ path: '', component: ClientCatalogComponent }]
  },
  {
    path: 'regions',
    component: PublicLayoutComponent,
    children: [{ path: '', component: RegionsComponent }]
  },

  // B2C Space (ROLE_USER only)
  {
    path: 'b2c',
    component: ClientLayoutComponent,
    canActivate: [b2cGuard],
    children: [
      { path: '', redirectTo: 'dashboard', pathMatch: 'full' },
      { path: 'dashboard', component: ClientDashboardComponent },
      { path: 'my-garden', component: MyGardenComponent },
      { path: 'catalog', component: ClientCatalogComponent },
      { path: 'regions', component: RegionsComponent },
      {
        path: 'design-3d',
        loadComponent: () =>
          import('./features/client/design-3d/design-3d.component').then((m) => m.Design3dComponent)
      },
      { path: 'devices', component: ClientDevicesComponent },
      { path: 'analysis', component: PlantAnalysisComponent },
      { path: 'assistant', component: ClientAssistantComponent },
      { path: 'services', component: ClientGardenersComponent },
      { path: 'gardeners', redirectTo: 'services', pathMatch: 'full' },
      { path: 'water-reports', component: WaterReportsComponent },
      { path: 'notifications', component: ClientNotificationsComponent },
      { path: 'profile', component: UserProfileComponent }
    ]
  },

  // B2B Space (ROLE_PRO only)
  {
    path: 'b2b',
    component: B2bLayoutComponent,
    canActivate: [b2bGuard],
    children: [
      { path: '', redirectTo: 'dashboard', pathMatch: 'full' },
      { path: 'dashboard', component: B2bDashboardComponent },
      { path: 'profile', component: B2bProfileComponent },
      { path: 'services', component: B2bServicesComponent },
      { path: 'requests', component: B2bRequestsComponent },
      { path: 'projects', component: MyGardenComponent },
      {
        path: 'design-3d',
        loadComponent: () =>
          import('./features/client/design-3d/design-3d.component').then((m) => m.Design3dComponent)
      },
      { path: 'devices', component: ClientDevicesComponent },
      { path: 'catalog', component: ClientCatalogComponent },
      { path: 'regions', component: RegionsComponent },
      { path: 'assistant', component: ClientAssistantComponent },
      { path: 'account', component: UserProfileComponent }
    ]
  },

  // Admin Space (ROLE_ADMIN only)
  {
    path: 'admin',
    component: AdminLayoutComponent,
    canActivate: [adminGuard],
    children: [
      { path: '', redirectTo: 'overview', pathMatch: 'full' },
      { path: 'overview', component: AdminOverviewComponent },
      { path: 'users', component: AdminUsersComponent },
      { path: 'services', component: AdminServicesComponent },
      { path: 'requests', component: AdminRequestsComponent },
      { path: 'catalog', component: AdminCatalogComponent },
      { path: 'diseases', component: AdminDiseasesComponent },
      { path: 'iot-fleet', component: AdminIotFleetComponent }
    ]
  },

  // Legacy /app/** redirect
  { path: 'app/b2b', redirectTo: 'b2b/dashboard', pathMatch: 'full' },
  { path: 'app/gardeners', redirectTo: 'b2c/services', pathMatch: 'full' },
  { path: 'app', redirectTo: 'b2c/dashboard', pathMatch: 'full' },
  { path: 'app/:child', redirectTo: 'b2c/:child', pathMatch: 'full' },

  { path: '**', redirectTo: '' }
];

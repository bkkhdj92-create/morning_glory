import { CanActivateFn, Router } from '@angular/router';
import { inject } from '@angular/core';
import { AuthService } from '../services/auth.service';

export const b2cGuard: CanActivateFn = () => {
  const auth = inject(AuthService);
  const router = inject(Router);
  if (!auth.isAuthenticated()) {
    return router.createUrlTree(['/auth']);
  }
  if (auth.isClient()) {
    return true;
  }
  return router.createUrlTree([auth.roleHomePath(auth.currentUser()?.role)]);
};

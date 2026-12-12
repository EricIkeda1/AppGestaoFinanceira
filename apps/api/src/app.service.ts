import { Injectable } from '@nestjs/common';

@Injectable()
export class AppService {
  getHealth() {
    return {
      name: 'CR3S1A API',
      status: 'ok',
      timestamp: new Date().toISOString(),
    };
  }
}
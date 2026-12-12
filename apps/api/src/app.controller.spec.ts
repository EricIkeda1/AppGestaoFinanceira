import { Test, TestingModule } from "@nestjs/testing";
import { AppController } from "./app.controller.js";
import { AppService } from "./app.service.js";

describe("AppController", () => {
  let controller: AppController;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      controllers: [AppController],
      providers: [AppService],
    }).compile();

    controller = module.get<AppController>(AppController);
  });

  it("deve informar que a API está saudável", () => {
    const result = controller.getHealth();

    expect(result.name).toBe("CR3S1A API");
    expect(result.status).toBe("ok");
    expect(result.timestamp).toBeDefined();
  });
});

import { plainToInstance } from 'class-transformer';
import { IsBooleanString, IsEnum, IsInt, IsString, Max, Min, validateSync } from 'class-validator';

class EnvironmentVariables {
  @IsEnum(['development', 'test', 'production']) NODE_ENV = 'development';
  @IsInt() @Min(1) @Max(65535) PORT = 3000;
  @IsString() DATABASE_HOST!: string;
  @IsInt() @Min(1) @Max(65535) DATABASE_PORT = 5432;
  @IsString() DATABASE_NAME!: string;
  @IsString() DATABASE_USER!: string;
  @IsString() DATABASE_PASSWORD!: string;
  @IsBooleanString() DATABASE_SSL = 'false';
}

export function validate(configuration: Record<string, unknown>): EnvironmentVariables {
  const validated = plainToInstance(EnvironmentVariables, configuration, {
    enableImplicitConversion: true,
  });
  const errors = validateSync(validated, { skipMissingProperties: false });
  if (errors.length > 0) throw new Error(errors.toString());
  return validated;
}

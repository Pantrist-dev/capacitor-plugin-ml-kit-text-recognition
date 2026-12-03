import { WebPlugin } from '@capacitor/core';

import type { CapacitorPluginMlKitTextRecognitionPlugin, DetectImageOptions, TextDetectionResult } from './definitions';

export class CapacitorPluginMlKitTextRecognitionWeb extends WebPlugin implements CapacitorPluginMlKitTextRecognitionPlugin {
  detectText(_options: DetectImageOptions): Promise<TextDetectionResult> {
    return Promise.reject("Web Plugin Not implemented");
  }
}

import TextArea from './text-area';
import autofocusAndSelect from '../modifiers/autofocus-and-select';
import type { TOC } from '@ember/component/template-only';

interface AutofocusElasticTextareaSignature {
  Args: {
    onEnterPressed?: (value: string) => void;
    onEscapePressed?: () => void;
    value?: string | null;
  };
  Element: HTMLTextAreaElement;
}

export default <template>
  <TextArea
    @value={{@value}}
    @onEnterPressed={{@onEnterPressed}}
    @onEscapePressed={{@onEscapePressed}}
    class="elastic"
    {{autofocusAndSelect}}
    ...attributes
  />
</template> satisfies TOC<AutofocusElasticTextareaSignature>;

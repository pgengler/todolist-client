import SingleLineTextarea from './single-line-textarea';
import type { TOC } from '@ember/component/template-only';

interface ElasticTextareaSignature {
  Args: {
    onEnterPressed?: (value: string) => void;
    onEscapePressed?: () => void;
    value?: string | null;
  };
  Element: HTMLTextAreaElement;
}

export default <template>
  <SingleLineTextarea
    @value={{@value}}
    @onEnterPressed={{@onEnterPressed}}
    @onEscapePressed={{@onEscapePressed}}
    class="elastic-textarea"
    ...attributes
  />
</template> satisfies TOC<ElasticTextareaSignature>;

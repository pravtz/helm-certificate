{{/*}}
Criar as nossas tags
{{*/}}

{{- define "app.labels" -}}
app: {{ .labels.app | quote }}
env: {{ .labels.env | quote }}
live: {{ .labels.live | quote }}
{{- end -}}


{{/*}}
vamos definir os limites de recursos
{{*/}}

{{- define "app.resources" -}}
requests:
  memory: {{ .resources.requests.memory | default "128Mi" | quote }}
  cpu: {{ .resources.requests.cpu | default "100m" | quote }}
limits:
  memory: {{ .resources.limits.memory | default "256Mi" | quote }}
  cpu:  {{ .resources.limits.cpu | default "500m" | quote }}
{{- end -}}

{{/*}}
vamos definir as portas
{{*/}}


{{- define "app.ports" -}}
{{- range .ports }}
- name: {{ .name }}
  containerPort: {{ .containerPort }}
  protocol: {{ .protocol | default "TCP" }}
{{- end }}
{{- end }}
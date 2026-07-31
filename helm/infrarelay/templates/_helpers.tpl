{{- define "infrarelay.name" -}}infrarelay{{- end }}
{{- define "infrarelay.labels" -}}
app.kubernetes.io/name: {{ include "infrarelay.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

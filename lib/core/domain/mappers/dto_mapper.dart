/// Feature mappers implement this to keep DTO → domain conversion explicit.
abstract interface class DtoMapper<D, E> {
  E map(D dto);
}

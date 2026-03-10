import axios, { AxiosError } from 'axios';
import {
    BadGatewayException,
    GatewayTimeoutException,
    InternalServerErrorException,
    Logger,
} from '@nestjs/common';

// Map Axios errors from upstream services into user-facing HTTP errors.
export function mapAxiosErrorToHttpException(error: unknown, serviceLabel = 'external service'): never {
    if (axios.isAxiosError(error)) {
        Logger.error(error, `ExternalError - ${serviceLabel}`);
        const axiosError = error as AxiosError;
        const code = axiosError.code?.toUpperCase();

        // Timeouts
        if (code === 'ECONNABORTED' || code === 'ETIMEDOUT') {
            throw new GatewayTimeoutException(`Upstream ${serviceLabel} timed out`);
        }

        // Connection or DNS issues
        if (code && ['ECONNREFUSED', 'ENOTFOUND', 'EAI_AGAIN', 'EHOSTUNREACH', 'ECONNRESET'].includes(code)) {
            throw new BadGatewayException(`Cannot reach upstream ${serviceLabel}`);
        }

        // Upstream responded with an error status
        if (axiosError.response) {
            const status = axiosError.response.status;
            throw new BadGatewayException(`Upstream ${serviceLabel} failed with status ${status}`);
        }
    }

    // Unknown error shape
    Logger.error(error, `UnknownError - ${serviceLabel}`);
    throw new InternalServerErrorException(`Unexpected error calling ${serviceLabel}`);
}

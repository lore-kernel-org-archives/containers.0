Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653763;
	b=hhYks+6W/w8VKn5i51t1w10+EnA1Tmg5yK7iB8JijNvdTv0Y0rqbzSkwxAPyPuPZoytF
	 QlGgVmOIUzncjUup++ecwe+Z6okSyvthgDkG1Fcfn9HB4e/oyno9FWluoJWwhbqda+yr+
	 ehSRsVsA+xYKrE1/jzzKlOp8Wr/qAZ79RH8WBTzPYnMNY6mrb+ENy7aAt43AaiFyeGWxY
	 8CLqNjfL2cvV/AKK5ffDt4zfSbB0FDaccfd0+rwMFARZoPkDzFcvFr5/1EdbVxd3/1V1Z
	 KuQpx4Zrdx/f+g7Ajem25ub7J+2pGj0Lzdoj58FcDkiApDdoKVWO1gipUTPtq7nqWsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=+M8F9sXFob/3r1PmE8U6bN0NNINv/I/axbPAjBbPsO0=;
	b=1zfNllW2e19QEz+iZ3zjSJ3Bw22csyCXRBzOzudFcjyXrEY9UVKoMbFuucHNVeyRSeBQ
	 wFXvQZgrIaRlX7f4iCnpXrDhxlKrWXbOhMDOeXjGucDwPIhZHmiWIdx1IRamAu8SW67QY
	 SAEHpYyrFSDaC1bwROu8ilIIlNiOVR20G5RU2u/AFn6c+ZLzLQtvQZfMrxn9tgl0x6lt7
	 UaHnq8zqsmYXmJG79PfBk2qfS9SDRMTorhqJnSRe0uB+Jm07LLEPq605N9olRFbsVtIo1
	 GLmW6Limz0YN4WEiAlTGcZx/+u/snlOi2Dvf9kC+mESIRPBZgFYFhRMRXrAoTVRSh3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fSCg1Wk1;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4B5606A31F
	for <containers@lists.linux.dev>; Mon,  7 Dec 2026 14:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C4B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fSCg1Wk1
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso32799965e9.3
        for <containers@lists.linux.dev>; Mon, 07 Dec 2026 06:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796653762; x=1797258562; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+M8F9sXFob/3r1PmE8U6bN0NNINv/I/axbPAjBbPsO0=;
        b=fSCg1Wk1SThmWWLUjFgElJw53z8jr+RWo2ybbl9t64LoWaAux+9O/xUlhqNI70+9v0
         9cYaMYNCuAiVghQT4Dg0mqw/8EFa1LVOrdthnMehb+htSrIuuW3ZYOc+wRkvIzeHbv6L
         SRZj8+xaf+7/VpDkcqDpbHBemWusQLFDO8EAErdzn1CCwnTV7tlNVI7/CEhMeAxIQ/yV
         bC/yZ8nXGWOp+VNi+i+7UjZ3msdzOW4fRlSqUexn7tEIQDPFuVdkw5ekrQtGDzjPVPS4
         cvXnp6A9JyWH1MEUpny9Jsz5M80qeof5Guf3LltIFkycw3luTS92vq4JlBeTWhjNEkvs
         +rAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653762; x=1797258562;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+M8F9sXFob/3r1PmE8U6bN0NNINv/I/axbPAjBbPsO0=;
        b=sn/Czc1ratXn/PXnKUeksVOJEefYyCBHRQaPYvfTDaiGASI7MJWeWqxeaZbAsH9Q3W
         JVS9fcN1ygQ/+bi5CkFVPAh7vyu2CV6kegXmc9vV9eCCvOXYNR0YvRgZbreWieTD4QtI
         AxuyK3CZLlw859JWQMXte2Q+eDvM8+UabcON28S6e5P/kz+jg8DspO2aVBs8UjD0AjTq
         DHlklj7B9To+3jpzbeh/uRIBbkoUx3lthj0S8q95t4fb5w/XadYeuITT9TrvxLUVbBw7
         Tf4N7LZmcDx0kI/JHMGqDqgB0PVH+5BMUV4XyHAwCwFlSSOmnjPBik2FNB1FDbqgnWnw
         9WqA==
X-Forwarded-Encrypted: i=1; AL+hErF6/vnjhqoYOl7QmtlcE1MAyg4kguwIyUjm0lg+8uOeIzC1GP3jXugLuLxdTARK2eLcq1K/Hd848z4R@lists.linux.dev
X-Gm-Message-State: APuU4Z+s4lp4jc1HXwDk3KDcX84cwP7M+IgvWNN/izI2KMbPSiDrV5Fc
	jA1Q2lhyVdnE9vffZDF9l6dLf3aHd0T8kTal3ruWXYvDI5S4vLO7hXzjU2sC00Wp5TfT
X-Gm-Gg: AZFdTZeShRrGiHlozWS017hYghHkJOIsfTBKDjej3yH8ubHasjl+q2TZBuQZQl2RFis
	lhPnyGMIRE3OlQIO51LVqX5qPZk/JerzvAF8GJkarbjLkJpAnP0LkfRf/GTGfsWutnFZeYPiH8o
	obGS8poELODw8VQLtFUyS8/H5NrMc2xV0yPkhG5V/8VbTqq4YrqzP4iPji3APDBLQ5Vs/BLoUGl
	5OFbEtHYBWYzRDSrfZ/SyOJmz6cqcoagzmJ2PvpzxNKonNkc7Q02FNNggzjGnsIz4ry+07L6FHD
	gcB8WJLfe3p4gl/O3NVcf/haaK6vV/6XAbfxXXn5ADsbiIFb40DYOIxS8LRZngUvwSH76BqHuJ0
	rUqDKmaVoTtxhu+0U3kmTdJjTw91XbYOMlWof12JONshQtNmVgVBBNoAbFseT0dx5KAUvHcKo5/
	JMJWp/nRn5PaajezP5gbsG2Sud4pScOy/lcsgl/3/hN3diI7UmeXYgwG0VSGAoiRBbPP7SrXFOT
	GsRrri8hU1nOjPyZ8eOjZQhXEdX7MjgcH5F4VLtCwxJUTTD9dM5uQVUWSOA/i6Io6Q/Sa0TGWJg
	XxoocZzJiemueX973nfn5f5Fs0PRaiYt4pMKIgJC6jo977FhX8BXgbP/YzdoqCM8lLHJXxoWhYX
	eX0FUAlRfZfIlbje7vZ6/OwvmsSgIILJmEj1eOhi+kV7FMg44gCBrWs88
X-Received: by 2002:a05:600c:620b:b0:4bb:c9f8:aeb with SMTP id 5b1f17b1804b1-4bbeb6ece1bmr197948245e9.1.1796653761931;
        Mon, 07 Dec 2026 06:29:21 -0800 (PST)
Received: from ?IPv6:2003:cf:572c:2800:b917:6cf0:14d0:3cb2? (p200300cf572c2800b9176cf014d03cb2.dip0.t-ipconnect.de. [2003:cf:572c:2800:b917:6cf0:14d0:3cb2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm404061985e9.8.2026.12.07.06.29.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:29:21 -0800 (PST)
Message-ID: <70ae462e096720ad818dd69bd4f55af233e892c6.camel@amutable.com>
Subject: Re: [PATCH v2] userns: skip id map lookup for init_user_ns
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Li Qiang <liqiang01@kylinos.cn>, Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Seth Forshee <sforshee@kernel.org>, Alexander
 Viro	 <viro@zeniv.linux.org.uk>, Bradley Morgan <bradley.morgan@linux.dev>,
 	linux-fsdevel@vger.kernel.org, containers@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:29:20 +0100
In-Reply-To: <20261205095025.185272-1-liqiang01@kylinos.cn>
References: <20261205095025.185272-1-liqiang01@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-05 at 17:49 +0800, Li Qiang wrote:
> Converting a UID, GID or project ID in init_user_ns calls
> map_id_down()/map_id_up(), executes smp_rmb(), and walks a single
> immutable identity extent. Return the input directly in the six
> make_k*() and from_k*() helpers when the namespace is init_user_ns,
> avoiding the call overhead and barrier. For (u32)-1, this returns the
> same value as a failed lookup.
>=20
> An earlier equivalent version measured on a 256-CPU Hygon C86-4G
> running a 6.6 kernel with user namespaces and return thunks enabled
> gave:
>=20
> =C2=A0 Workload=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Baseline=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 Patched=C2=A0=C2=A0=C2=A0=C2=A0 Delta
> =C2=A0 getuid()=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 141.8 ns=C2=
=A0=C2=A0=C2=A0=C2=A0 128.5 ns=C2=A0=C2=A0=C2=A0=C2=A0 -9.4%
> =C2=A0 getresuid()=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 366.1 ns=C2=A0=C2=A0=C2=A0=
=C2=A0 326.6 ns=C2=A0=C2=A0=C2=A0 -10.8%
> =C2=A0 setfsuid(-1)=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 167.1 ns=C2=A0=C2=A0=C2=A0=C2=A0=
 141.6 ns=C2=A0=C2=A0=C2=A0 -15.2%
> =C2=A0 fstat() on tmpfs=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 437.4 ns=C2=A0=C2=A0=C2=A0=C2=A0 413.0 ns=C2=A0=C2=
=A0=C2=A0=C2=A0 -5.6%
> =C2=A0 fstat(), 256 threads=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 447.3 Mop=
/s=C2=A0 485.3 Mop/s=C2=A0=C2=A0=C2=A0 +8.5%
> =C2=A0 fstat() in a child userns=C2=A0=C2=A0=C2=A0 437.6 ns=C2=A0=C2=A0=
=C2=A0=C2=A0 437.6 ns=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0.0%
>=20
>=20
> Signed-off-by: Li Qiang <liqiang01@kylinos.cn>

Looks good to me.

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

> ---
> Changes in v2:
> - Drop the two three-argument wrappers. Check for init_user_ns in
> each
> =C2=A0 conversion function so the fallback uses that ID type's map (Alex)=
.
> - Drop the long comment (Alex, Bradley) and clarify the (u32)-1 case
> =C2=A0 in the commit message.
> - Identify the 6.6 kernel used for the v1 measurements.
>=20
> v1:
> https://lore.kernel.org/r/20261204064759.49001-1-liqiang01@kylinos.cn
>=20
> =C2=A0kernel/user_namespace.c | 24 ++++++++++++++++++------
> =C2=A01 file changed, 18 insertions(+), 6 deletions(-)
>=20
> diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
> index cd748e1cbace..6bfd7a0d1ad2 100644
> --- a/kernel/user_namespace.c
> +++ b/kernel/user_namespace.c
> @@ -422,7 +422,9 @@ u32 map_id_up(const struct uid_gid_map *map, u32
> id)
> =C2=A0 */
> =C2=A0kuid_t make_kuid(struct user_namespace *ns, uid_t uid)
> =C2=A0{
> -	/* Map the uid to a global kernel uid */
> +	if (ns =3D=3D &init_user_ns)
> +		return KUIDT_INIT(uid);
> +
> =C2=A0	return KUIDT_INIT(map_id_down(&ns->uid_map, uid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(make_kuid);
> @@ -441,7 +443,9 @@ EXPORT_SYMBOL(make_kuid);
> =C2=A0 */
> =C2=A0uid_t from_kuid(struct user_namespace *targ, kuid_t kuid)
> =C2=A0{
> -	/* Map the uid from a global kernel uid */
> +	if (targ =3D=3D &init_user_ns)
> +		return __kuid_val(kuid);
> +
> =C2=A0	return map_id_up(&targ->uid_map, __kuid_val(kuid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(from_kuid);
> @@ -490,7 +494,9 @@ EXPORT_SYMBOL(from_kuid_munged);
> =C2=A0 */
> =C2=A0kgid_t make_kgid(struct user_namespace *ns, gid_t gid)
> =C2=A0{
> -	/* Map the gid to a global kernel gid */
> +	if (ns =3D=3D &init_user_ns)
> +		return KGIDT_INIT(gid);
> +
> =C2=A0	return KGIDT_INIT(map_id_down(&ns->gid_map, gid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(make_kgid);
> @@ -509,7 +515,9 @@ EXPORT_SYMBOL(make_kgid);
> =C2=A0 */
> =C2=A0gid_t from_kgid(struct user_namespace *targ, kgid_t kgid)
> =C2=A0{
> -	/* Map the gid from a global kernel gid */
> +	if (targ =3D=3D &init_user_ns)
> +		return __kgid_val(kgid);
> +
> =C2=A0	return map_id_up(&targ->gid_map, __kgid_val(kgid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(from_kgid);
> @@ -557,7 +565,9 @@ EXPORT_SYMBOL(from_kgid_munged);
> =C2=A0 */
> =C2=A0kprojid_t make_kprojid(struct user_namespace *ns, projid_t projid)
> =C2=A0{
> -	/* Map the uid to a global kernel uid */
> +	if (ns =3D=3D &init_user_ns)
> +		return KPROJIDT_INIT(projid);
> +
> =C2=A0	return KPROJIDT_INIT(map_id_down(&ns->projid_map, projid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(make_kprojid);
> @@ -576,7 +586,9 @@ EXPORT_SYMBOL(make_kprojid);
> =C2=A0 */
> =C2=A0projid_t from_kprojid(struct user_namespace *targ, kprojid_t
> kprojid)
> =C2=A0{
> -	/* Map the uid from a global kernel uid */
> +	if (targ =3D=3D &init_user_ns)
> +		return __kprojid_val(kprojid);
> +
> =C2=A0	return map_id_up(&targ->projid_map, __kprojid_val(kprojid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(from_kprojid);
>=20
> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29

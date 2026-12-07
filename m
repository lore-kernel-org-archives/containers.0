Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653326;
	b=QfFNMaC36LAfb85MNf4KL9QvQsqXoazAWQ9vUBAY6upZx6W/UFSMPdCeg7/sTFzBw460
	 CM9vxlHhHLLtwiD2YzsLtrfVfDE/zAQNMAdJHb9chnVHBly2KoL2SjbT63VIKceMcnIzS
	 6IG4ZrIUTzxSaEc9mDMqTmRecoL/ZlyJSuOeoM6d61t7Rp+HwP3Vkiop+9IPkY8Qp9ZkB
	 91TOTMIozOTPJHyXqqW3PSzK63ovfRRNlSJSoYRy2GVVy9aM8Coqjy3n3SIyJFYvGbFss
	 WDMCQmwf2dkfbmQaenMMaTaz8YxqRGt6DF7GI6qfPDJ/kvYmgnwgPmBRFPJKXgiQe0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=GT6YsvtxkCXEmQaPCLtPM7qT26FW78Z5iE9kft1E0Wg=;
	b=qVodGlapu15zUAuLEVnR/4FlcKYbHgeW1qfgeE4yM4kgCVhKOLfFISGZqN1KbB9eq2SI
	 +1bRWZmC2Hx4IoczE6w72WNkYIOmI/9mU5bPZLz+u4qO46iFj61oq4stHMjWyr0QICygp
	 OzXDyZkaj6BEXkTCYc/lm81cbMWZ7DSN6cegoSeX2m0j3XIeGe4Ylz3ThPBFTcseBcAE4
	 o1JwohFMcgeS3tXLn5nKum9Q3RzDj0ZKhgTdtFeLv2fUPmZQqef8sCUlyRcO7vRUjaPky
	 HQUYSDfIyurYy2N8BMU/9YulodXW3wWZ037akJ5+1RIG8eMJ/NIc2prrsni0P/baDZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LC7gP61p;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39081606A326
	for <containers@lists.linux.dev>; Mon,  7 Dec 2026 14:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39081606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LC7gP61p
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so2842596f8f.3
        for <containers@lists.linux.dev>; Mon, 07 Dec 2026 06:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796653324; x=1797258124; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GT6YsvtxkCXEmQaPCLtPM7qT26FW78Z5iE9kft1E0Wg=;
        b=LC7gP61pJSwYw2VHL8/jPzkrE9TvwpXeHaIMLeP8wF7V7SeVmI89znoVhhjjTlbWBK
         Js60Zl2GMvUHadzE6OxUu3b3HzcJLNasjFMXJCl/xs/poRJDzpeiqm7bZbgeWoD//5iS
         Bx22HPGyy285kRAOPxsMDaqzFMB8S3bTicy1GT3HjPrpt/efn5GXTa/NgJJGnHkvCPdS
         DMzJnjstFYUUCgTPtHe7hndP7yYOEIO5z19ZBWwXGz7TOo7FK2CcViUKWYqO5XMft+aI
         kTu/tbTNjwx2TMUnQjpENBpQI6TjvDfZltjvdDHHwqXozSmvcC4tG+KAyQ1rEgbOCHu0
         63uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653324; x=1797258124;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GT6YsvtxkCXEmQaPCLtPM7qT26FW78Z5iE9kft1E0Wg=;
        b=cuHH12Cxute5AD3WnAND0cT20nl5c2q7j6d08M7568+J5OEF8rYZCu/FS6mLkJ8xV9
         EvgslOaGJ6I6jHu60c27EQZ5EFq23FCbURUSiV+5AiMBwb9sSQgffFGSj1q2On0K7MSi
         G2DOFwfx4AmMlulLI535BvvQdpO34zdNrUeq+/eDELzyg/KjXmrZD2+xjo70kSuZikO1
         5RW7qqF0FgvTY7kCe9s6KbldDs2Nfo49ML1oTjPk/tb5LqzcgH/JplLL1PNErXqmyJcF
         6e757tjoArVQmE58MDKsd7DBUqbHYwngkzLspH5ucyHsbiRj/DWqYoFo/sgJJXhlD56/
         40yw==
X-Forwarded-Encrypted: i=1; AL+hErEPozWOor6E2e/GLoccVZ5b+MwcUe6DI779r4V7SdG3rEjDcOUJd6FJTQbGWXYSYyWMQ6s28HdVjPAe@lists.linux.dev
X-Gm-Message-State: AB4q+uGERnQv0kNNFBZ/vO7ybvnc/rEF/w4SOTJ5HzuP2UHMWcMokuQj
	7ya1oL+4/xRJClG+FPFazXFVdppmkumQjWCdSuy7QPUSZYHQRGXKadXygpREYXZHRR2t
X-Gm-Gg: AZFdTZeCVcPzWojHM8eDvxO3K4cLnia11sB8jWN6GTUsSoBxpc+gpJySHy+Q1CAA3FA
	DzgE4mGH1KALsOFod88xPdsX8JXdk7192aRRcfy4o6un+T0cD3T3IzTjAaGaqayLDxNfa9YVrl3
	6vYU0FfVsZK/3sfokulPPR44nYRod1z/Q+9VQ64Y79yHCCeIJCTmNIo8ZOvlZ1lkuUNoxh+oABR
	Fz5UhgyBWpf5lMOX7H8y8CPPaUkoc8APchFAiTkUktBiPW1C7RhuzHK1PQmoe66xrNrCHBwaiWo
	P8zjVR5v+xoTENIlQufdjcpnkrIaDkSXHhD276uyVXONFgBrO3kb/EI3Wj1GU4KTKa2zg/ky1Gv
	mgg6KyvafvEXC8O6q4N7PIEwk2/sWbI3y3kZtBxkzmJ9De6o2LqmxzTLz04IpR6+OcSEKKSlZOO
	kmE2I+6wNXTgmulUzIP49Wfa4uVRlSFEpe4MWqVZKcY6sX/a8tyAuFBI4pie3yZJBDmiLSo2ETk
	WmiUZkuBiPA3cJAgvLO04OGt2kGc5vKSA0/kmDkoSzZw5ONby4Iz9fnWbOyWhlZJHh5kcEWrDWT
	WwAXaoZACuXde4Yk9MGgwKW55douq5qrOeejAiSNPK5pZGeRYuzJk2sGjNdJgiinwtwy5mKN8e1
	N7cO6bSonHKFYl7D9CmBYzu3pW1u8QgwbU/bFq1MLMHDao3gerAuWB4xW
X-Received: by 2002:a05:6000:2411:b0:492:cd78:7137 with SMTP id ffacd0b85a97d-4d1e291c3d5mr22472087f8f.8.1796653324438;
        Mon, 07 Dec 2026 06:22:04 -0800 (PST)
Received: from ?IPv6:2003:cf:572c:2800:b917:6cf0:14d0:3cb2? (p200300cf572c2800b9176cf014d03cb2.dip0.t-ipconnect.de. [2003:cf:572c:2800:b917:6cf0:14d0:3cb2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm23709448f8f.32.2026.12.07.06.22.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:22:04 -0800 (PST)
Message-ID: <01102b0073f2dd4284820355b133d51e89279be2.camel@amutable.com>
Subject: Re: [PATCH] userns: skip id map lookup for init_user_ns
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Li Qiang <liqiang01@kylinos.cn>, Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Seth Forshee <sforshee@kernel.org>, Alexander
 Viro	 <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org, 
	containers@lists.linux.dev, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:22:02 +0100
In-Reply-To: <20261205095137.185320-1-liqiang01@kylinos.cn>
References: <20261204064759.49001-1-liqiang01@kylinos.cn>
	 <197b33ecbf0b1fb9fb941f38dfb26a068cbc4d82.camel@amutable.com>
	 <20261205095137.185320-1-liqiang01@kylinos.cn>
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

On Sat, 2026-12-05 at 17:51 +0800, Li Qiang wrote:
> Hi Alex,
>=20
> Thanks for the review. I've dropped the long comment in v2.
>=20
> > Then you can just take &ns->uid_map and pass it down.

Dear Li,

>=20
> The wrappers also served the GID and project ID paths, which need
> gid_map and projid_map respectively. I've removed both wrappers and
> moved the init_user_ns check into the six conversion functions. Each
> function now takes just the namespace and the ID, and the fallback
> still uses the appropriate map.

yeah, I believe you did it right. Sorry for misleading you.

Kind regards,
Alex

>=20
> Thanks,
> Li Qiang

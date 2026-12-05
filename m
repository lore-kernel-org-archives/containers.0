Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443342;
	b=QxyINxeLii6vqwFARySd+IqaZPIsWbKCsaN30jJsoz4nreoKmt6xkO171QH5mtVZWdXN
	 Dab46taPWMoEYv9R43GiklohTEcQXl1hmdJpoWY7+Y3TzEEMEnT0E+fgi1tulDZc0uiwD
	 keIRK92+vI6a105g8tEKV/zSReg6LJWuBcE4F4wBcbXnJ1I2pQ+WFgs7kEEWgAT/A4yjG
	 znUcFO44/ayJ0gkBKyT3NWcIZt4F6XVEvMEr447umF74ojqUm/KxO1PZENvA/0encFOX1
	 ADaDR0HDB6aLLcSckH28d606owUj1MrK+X9QUsvS+c5EVaOeHZqU7sovbp7bGy+GhTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443342;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=Ce2YWfnNrqm/Fb+i31YRQalsDq9zawwc4ATLBW8zv5U=;
	b=vQr05eGTiPOyhdyONFnDoLSSHY8eMgnYZQAZSgUAMg8eij/pyYTytqncq2nDxFe/QwGo
	 g2lThoYk3hTE3J9Iht5XA0jGtIfpP5V0o8z1wKJ5dI/eTMW8WgJl5XTtT9qiAbHYfnsGJ
	 VCb/5gJq5jI1041gAHY49L8p7MC7noeW5sVIDHmMiXrjP3huZ0837tsDHCQt3e6MVJM3r
	 wRG2f4c9lRf4RzXuOjzBniAjuD/arIyZz0XLeB2WftSmO0AD1psSPDzMaSoSbsPSdtKXu
	 NA5Ez4v4kohS1LlGvNdlkPoyzUnAF/qrFJfrbpTXFdqKz70cZN0U1SfIMKHpPxXICEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SItcknwH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08EDF606A32D;
	Sat,  5 Dec 2026 04:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SItcknwH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 528F41F00A14;
	Sat,  5 Dec 2026 04:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443341;
	bh=Ce2YWfnNrqm/Fb+i31YRQalsDq9zawwc4ATLBW8zv5U=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=SItcknwHikqakHKEu5fUqSTV0fOu4Y59+FreTr2fQLg8+7ytwA/3MT6XoOfeAcYRz
	 WyIKhSyDX8b7uRYV3P7J4kWf2Cu+V45mPtesHetVIZtqtNRg1573VePiBKRkg0S2PT
	 vKfuIL+sphTFVRAvoyujzy0Xwo9B8qyVoraqfcD/9AkK73BH64AVgXPeqcRbBt+l+y
	 c3BQEXvi3y4tiPezDWJ6trKGELW0yhkftd4lLfG3chpEteALS2ZYjKF2xYkmf0OnuQ
	 iU8rvM/WOwL298E5JoXPXdqJjCQambZErWgqrMIf0X3KoUKRQR3L1P/HAt71NEa05X
	 r44IdRQqX5iVQ==
Content-Type: multipart/mixed; boundary="===============2721074207364235698=="
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <9cfea1e9e9863ed370abcbaef8b4e28c3daf810eebf6dc4c8c54a09a99c27853@mail.kernel.org>
In-Reply-To: <20261205032633.1702772-18-jarkko@kernel.org>
References: <20261205032633.1702772-18-jarkko@kernel.org>
Subject: Re: [RFC PATCH v10 17/28] signal: Support run fds in pidfd_send_signal()
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org,bpf@vger.kernel.org,containers@lists.linux.dev,linux-api@vger.kernel.org,linux-arch@vger.kernel.org,linux-doc@vger.kernel.org,linux-fsdevel@vger.kernel.org,linux-integrity@vger.kernel.org,linux-kernel@vger.kernel.org,linux-kselftest@vger.kernel.org,linux-mm@kvack.org,linux-security-module@vger.kernel.org,aleksa@amutable.com,alex@amutable.com,viro@zeniv.linux.org.uk,ast@kernel.org,akpm@linux-foundation.org,andrii@kernel.org,luto@amacapital.net,arnd@arndb.de,baolin.wang@linux.alibaba.com,bsegall@google.com,brauner@kernel.org,daniel@iogearbox.net,david@kernel.org,dhowells@redhat.com,dwmw2@infradead.org,dave@stgolabs.net,dietmar.eggemann@arm.com,eddyz87@gmail.com,emil@etsalapatis.com,ebiggers@kernel.org,georgia.garcia@canonical.com,giuseppe@scrivano.org,gnoack@google.com,hughd@google.com,ihor.solodrai@linux.dev,mingo@redhat.com,jmorris@namei.org,jack@suse.cz,jgg@nvidia.com,jlayton@kernel.org,jolsa@kernel.org,john.johansen@canonical.com,corbet@lwn.net,josef@toxicpand
 a.com,juri.lelli@redhat.com,kees@kernel.org,kprateek.nayak@amd.com,kpsingh@kernel.org,memxor@gmail.com,lennart@poettering.net,liam@infradead.org,manfred@colorfullife.com,martin.lau@linux.dev,matt@bobrowski.net,mgorman@suse.de,mhocko@suse.com,mic@digikod.net,rppt@kernel.org,neal@gompa.dev,oleg@redhat.com,paul@paul-moore.com,ptikhomirov@virtuozzo.com,peterz@infradead.org,rdunlap@infradead.org,serge@hallyn.com,sergeh@kernel.org,skhan@linuxfoundation.org,song@kernel.org,stephen.smalley.work@gmail.com,rostedt@goodmis.org,vschneid@redhat.com,vincent.guittot@linaro.org,yonghong.song@linux.dev,zygmunt.krynicki@canonical.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 04:02:15 +0000 (UTC)

--===============2721074207364235698==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> signal: Support run fds in pidfd_send_signal()

TL;DR: Nits only in runfd_send_signal(): the sig < 0 check is redundant with
valid_signal(), and the any_other flag duplicates other_err.

> diff --git a/kernel/runfd.c b/kernel/runfd.c
> --- a/kernel/runfd.c
> +++ b/kernel/runfd.c

[ ... ]

> +int runfd_send_signal(struct file *file, int sig,
> +		      struct siginfo __user *info, unsigned int flags)
> +{
> +	struct run *run = file->private_data;
> +	struct pid_namespace *pid_ns = run->ns->pid_ns_for_children;
> +	bool any_success = false;
> +	bool any_other = false;
> +	bool any_perm = false;
> +	int other_err = 0;
> +	struct pid *pid;
> +	int nr;
> +
> +	if (info || flags || sig < 0 || !valid_signal(sig))
> +		return -EINVAL;

This isn't a bug, but is the sig < 0 test needed here?  valid_signal() takes
an unsigned long, so it already rejects negative values.

[ ... ]

> +			} else if (err != -ESRCH && !any_other) {
> +				any_other = true;
> +				other_err = err;
> +			}
> +		}
> +		read_unlock(&tasklist_lock);
> +	}
> +
> +	if (any_success)
> +		return 0;
> +	if (any_other)
> +		return other_err;

This isn't a bug, but could other_err stand on its own here (!other_err in
the loop and if (other_err) return other_err;)?  any_other is only set
together with a non-zero other_err, so it carries the same information.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47474652355
--===============2721074207364235698==--

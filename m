Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620707;
	b=ukUrnui7DR3ekV8LOEktRU/YGxJtryF1Kqg2BS1eFttpLO3Wco/0qry4LHFgAhq62fPZ
	 +zPv2oH8EcHXE1FHs8pKZGUh5q3WeFygD+rudTQxwcwBAyk+uqO/YlhnvylUR2Pd4NyVx
	 ACVAUYkyOe0sGxGeLnwXu1nj2+w0iHDSnGL/cOn0e37RmABG4izy/yAmmtVEQU6jLB7XC
	 0Py+k2jO5aBjMKSQHI1b3DK8fUxM9erz5Re168Vet0/ZCoELF9j9FgdFAMi+EuyZ6f1Ak
	 m0mHgd2pjXEV94lebXRhn+3xQH2NtcWxLk9zZrtt5htWZNneZ3w/NkEl2CVFiIitqhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620707;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=+mL0fc9++hsZDTW1NsIlPMUKshpI8Ae3Vdy80SXP8sY=;
	b=fwlGoTXaTJRGGoHjUI82AGJ0ZcY2Pihl+JZCRoavo4qKWC/jQdnr9EcMk9bXYZ5/jD16
	 6x2IfAaKDsG32ZFiuxv9eiXEky3FbeMRkXFGEE+7+JGnBNzjSuFgf0FjfgTXb+2Kjcom+
	 veZCSOlkzB3patJ+BuEzpPQoGgJoWafoTQj1FUq2K0nBkguAMcmWkBXi3CntbpOo/XiR+
	 UDojl/nyejTakuwgMjPzZTP4x4RhmMU1VG3dMOsz6YQwujt8aWedzgXdjjTAtnKxf27ff
	 a67SUQtJ0UgsvQW0coc8klPY16BDMcxvlGCYZpm/Sv97j88wy3IwqC8dfa5A6ERLCZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gS+ieDjI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30B9606A69F;
	Mon,  7 Dec 2026 05:18:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gS+ieDjI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3AE41F0093B;
	Mon,  7 Dec 2026 05:18:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620707;
	bh=+mL0fc9++hsZDTW1NsIlPMUKshpI8Ae3Vdy80SXP8sY=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=gS+ieDjIzUJfjMfFKp29YGTF1qY1lZPDqDPvqqtZhtCbX1xtFekves9Lajs3zKLtE
	 F6/AXrzTmk13wFM8cmaN32u0LQMRmeZbEzU+6IXQ98Sl5F57QHxLn0AabH1dKd0Ml+
	 jJQCIQOo9cwWU6o1diOwDPee7Nh2vcvw0CrRFU9sU57aKbkmHqRVT0kCJq1/IhUy+d
	 kMw/eCrdBFdTZ/Yb2jgu95tt8dQIzkirWTh3jx27ao61FMmQ9CeQeuYI4LW+v19c09
	 QY5Av4iFSWDhmMc3lIsUiVft2xEBkFw5Rzs4W/DkT6LSiwOHz8ZnhP3GUSGqhDrXNe
	 LW3k2SHjnEIjA==
Content-Type: multipart/mixed; boundary="===============1525949941336557372=="
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <f4746fbc8e41bb192989feb3894e8037edba92d6c91697c4b3a0cbebfd42f581@mail.kernel.org>
In-Reply-To: <20261207044042.3902629-22-jarkko@kernel.org>
References: <20261207044042.3902629-22-jarkko@kernel.org>
Subject: Re: [RFC PATCH v11 21/29] fork: Support CLONE_INTO_RUNFD in clone3()
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org,bpf@vger.kernel.org,containers@lists.linux.dev,linux-api@vger.kernel.org,linux-arch@vger.kernel.org,linux-doc@vger.kernel.org,linux-fsdevel@vger.kernel.org,linux-integrity@vger.kernel.org,linux-kernel@vger.kernel.org,linux-kselftest@vger.kernel.org,linux-mm@kvack.org,linux-security-module@vger.kernel.org,aleksa@amutable.com,alex@amutable.com,viro@zeniv.linux.org.uk,ast@kernel.org,akpm@linux-foundation.org,andrii@kernel.org,luto@amacapital.net,arnd@arndb.de,baolin.wang@linux.alibaba.com,bsegall@google.com,brauner@kernel.org,daniel@iogearbox.net,david@kernel.org,dhowells@redhat.com,dwmw2@infradead.org,dave@stgolabs.net,dietmar.eggemann@arm.com,eddyz87@gmail.com,emil@etsalapatis.com,ebiggers@kernel.org,georgia.garcia@canonical.com,giuseppe@scrivano.org,gnoack@google.com,hughd@google.com,ihor.solodrai@linux.dev,mingo@redhat.com,jmorris@namei.org,jack@suse.cz,jgg@nvidia.com,jlayton@kernel.org,jolsa@kernel.org,john.johansen@canonical.com,corbet@lwn.net,josef@toxicpand
 a.com,juri.lelli@redhat.com,kees@kernel.org,kprateek.nayak@amd.com,kpsingh@kernel.org,memxor@gmail.com,lennart@poettering.net,liam@infradead.org,manfred@colorfullife.com,martin.lau@linux.dev,matt@bobrowski.net,mgorman@suse.de,mhocko@suse.com,mic@digikod.net,rppt@kernel.org,neal@gompa.dev,oleg@redhat.com,paul@paul-moore.com,ptikhomirov@virtuozzo.com,peterz@infradead.org,rdunlap@infradead.org,serge@hallyn.com,sergeh@kernel.org,skhan@linuxfoundation.org,song@kernel.org,stephen.smalley.work@gmail.com,rostedt@goodmis.org,vschneid@redhat.com,vincent.guittot@linaro.org,yonghong.song@linux.dev,zygmunt.krynicki@canonical.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 05:18:20 +0000 (UTC)

--===============1525949941336557372==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> fork: Support CLONE_INTO_RUNFD in clone3()

TL;DR: In runfd_finish_fork(), the -EINVAL to -EBUSY reclassification runs
after runfd_abort(), so it may race with a woken waiter and wrongly return
-EBUSY on a failed clone3(CLONE_INTO_RUNFD).

> diff --git a/kernel/runfd.c b/kernel/runfd.c
> --- a/kernel/runfd.c
> +++ b/kernel/runfd.c

[ ... ]

> +int runfd_finish_fork(struct kernel_clone_args *args,
> +		      struct task_struct *p)
> +{

[ ... ]

> +	ret = PTR_ERR(p);
> +	if (args->run_bootstrapping) {
> +		runfd_abort(run);
> +		if (ret == -EINVAL && !args->set_tid_size &&
> +		    (READ_ONCE(pid_ns->child_reaper) ||
> +		     (READ_ONCE(pid_ns->pid_allocated) & ~PIDNS_ADDING)))
> +			ret = -EBUSY;
> +	}

Can the -EBUSY reclassification here race with another caller?

runfd_abort() puts the run back to RUNFD_NEW and calls wake_up_all() on
run->waitq before pid_ns->child_reaper and pid_ns->pid_allocated are read.
Until then the failing caller holds RUNFD_STARTING exclusively, so the
check can only see a PID namespace that was entered outside runfd.

Once runfd_abort() has run, a woken waiter in runfd_prepare_fork() can move
the run to RUNFD_STARTING again and get through alloc_pid() in
copy_process().  That raises pid_allocated, and the failing caller then
turns its -EINVAL into -EBUSY.

For example, clone3(CLONE_INTO_RUNFD | CLONE_PIDFD | CLONE_PIDFD_AUTOKILL)
without CLONE_AUTOREAP fails in copy_process() with -EINVAL.  If a second
thread was blocked in wait_event_killable() at that point, the first
caller can return -EBUSY, which otherwise means the run already has PID 1.

Would it be better to do the reclassification before runfd_abort(), while
the run is still in RUNFD_STARTING?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47752458542
--===============1525949941336557372==--

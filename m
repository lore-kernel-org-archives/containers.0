Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796444272;
	b=4kdWenQY2IDOk/u/cgt/1OQ8pjhdG7GQdP/+jyG6F5+BYQP7ZO+yQYi313jv9oQbeJ1U
	 8gAopAMjZmC86yrcCL1oqq3chyq+NuqvJ6hWwyz54hc56R+ChNf1P4gTW4otIw35/4tuo
	 PP68uE+/xIZcy2oenFnMipDBXN6WH5C74/sR7ycL5POGgfgRLJi8XXV5+mVDGYLyHo0Kz
	 vUHW+D/nXZLpzCon0M9hL7U65c4IMmr5csqFXD2EUBJK3ZU1MJfP7e6sXrR4REhnxhz7d
	 XBRvOFjEOnwKQi4Z66brxwQkmOwq89PzGd2KoU3rvH9PWHAh7Kgxs3yU1PTBd+hQSsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444272;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=kwvCI6flBY0lXTN1VSAMe8/WrHIoeXquU0TzFb5yi8Y=;
	b=3COikmtwTth7Pkc77ZUe6KTqWN2/PAZvPq0mpYpKV9nQgtKSOkaUsQHjvBzCZXiKTCl8
	 oxUDBgqlmPb9ann5goLI8EhXceWbvWHw9TbM/yBUkkPsHu/cLEcZGkuUKbVbIdHobapaJ
	 MqYDKZ50uyuA8k6g0NqWTvD++6EkpPRzAO6roRuCnpX/tAodwHmq7PGo3/osoPyQQfYIt
	 fISV5DcTvX/3zJoFCMJWwh5VZkFEVppshtWb3+jZ3vwvQrWMkLHcbJd7W8WHUygx7SHWy
	 AsmnXOE/MBHEjUz8p65C46uPewSOsQAMZaDnDYMmO00lq2LsjlS4bMe6sQ7FeNp8jlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HE5EfmTL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDE3606A32F;
	Sat,  5 Dec 2026 04:17:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HE5EfmTL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CC4F1F0092B;
	Sat,  5 Dec 2026 04:17:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796444271;
	bh=kwvCI6flBY0lXTN1VSAMe8/WrHIoeXquU0TzFb5yi8Y=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=HE5EfmTLKOWCz7LIWGBLG+PbR9KUmuhn0I7++vlzEtKkQgkiozBiMuFWWXBRVOvsA
	 Nbc5inmSAZl97QP8YakP15D7BTcdYgJ7LnhAj4zhKSeDmAiAruzcqf/wNl8+4Zz4Ay
	 JBM4/oaafFeYzBziojKAhjY7szEQTQrXLbS1bkoquTi4GzPkcMa90LI5PY24PRO7zX
	 VgK8BuR4JxtzxSouI0gN7DSYJxwulPtN5LVOR0vt+cI6EvRRWhI/e0lhLauGV7aQ0z
	 N2b3wGyqkJ2kkxqwFq2OXRHvPh34+f3A3rrKoIvrz4r5OQli1Bb9AeKime8hqlGstH
	 OgSGfU67/sf1Q==
Content-Type: multipart/mixed; boundary="===============4011792300157996071=="
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <6a55c0f79ed188a3985b11f045ec7ca42736572ebea2162ff840a903d4d20fbc@mail.kernel.org>
In-Reply-To: <20261205032633.1702772-19-jarkko@kernel.org>
References: <20261205032633.1702772-19-jarkko@kernel.org>
Subject: Re: [RFC PATCH v10 18/28] fork: Support CLONE_INTO_RUN in clone3()
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org,bpf@vger.kernel.org,containers@lists.linux.dev,linux-api@vger.kernel.org,linux-arch@vger.kernel.org,linux-doc@vger.kernel.org,linux-fsdevel@vger.kernel.org,linux-integrity@vger.kernel.org,linux-kernel@vger.kernel.org,linux-kselftest@vger.kernel.org,linux-mm@kvack.org,linux-security-module@vger.kernel.org,aleksa@amutable.com,alex@amutable.com,viro@zeniv.linux.org.uk,ast@kernel.org,akpm@linux-foundation.org,andrii@kernel.org,luto@amacapital.net,arnd@arndb.de,baolin.wang@linux.alibaba.com,bsegall@google.com,brauner@kernel.org,daniel@iogearbox.net,david@kernel.org,dhowells@redhat.com,dwmw2@infradead.org,dave@stgolabs.net,dietmar.eggemann@arm.com,eddyz87@gmail.com,emil@etsalapatis.com,ebiggers@kernel.org,georgia.garcia@canonical.com,giuseppe@scrivano.org,gnoack@google.com,hughd@google.com,ihor.solodrai@linux.dev,mingo@redhat.com,jmorris@namei.org,jack@suse.cz,jgg@nvidia.com,jlayton@kernel.org,jolsa@kernel.org,john.johansen@canonical.com,corbet@lwn.net,josef@toxicpand
 a.com,juri.lelli@redhat.com,kees@kernel.org,kprateek.nayak@amd.com,kpsingh@kernel.org,memxor@gmail.com,lennart@poettering.net,liam@infradead.org,manfred@colorfullife.com,martin.lau@linux.dev,matt@bobrowski.net,mgorman@suse.de,mhocko@suse.com,mic@digikod.net,rppt@kernel.org,neal@gompa.dev,oleg@redhat.com,paul@paul-moore.com,ptikhomirov@virtuozzo.com,peterz@infradead.org,rdunlap@infradead.org,serge@hallyn.com,sergeh@kernel.org,skhan@linuxfoundation.org,song@kernel.org,stephen.smalley.work@gmail.com,rostedt@goodmis.org,vschneid@redhat.com,vincent.guittot@linaro.org,yonghong.song@linux.dev,zygmunt.krynicki@canonical.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 04:17:45 +0000 (UTC)

--===============4011792300157996071==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> fork: Support CLONE_INTO_RUN in clone3()

TL;DR: Design/cleanup question, not a bug: new pid_ns_is_adding() in fork.c
duplicates runfd_pidns_alive() and the loop in alloc_pid(), differing in
READ_ONCE() and init_pid_ns handling. Could they share one helper?

> diff --git a/kernel/fork.c b/kernel/fork.c
> --- a/kernel/fork.c
> +++ b/kernel/fork.c

[ ... ]

> @@ -2019,6 +2035,17 @@ static bool need_futex_hash_allocate_default(u64 clone_flags)
>  	return clone_flags & CLONE_VM;
>  }
>  
> +static bool pid_ns_is_adding(const struct pid *pid)
> +{
> +	int i;
> +
> +	for (i = pid->level; i >= 0; i--) {
> +		if (unlikely(!(pid->numbers[i].ns->pid_allocated & PIDNS_ADDING)))
> +			return false;
> +	}
> +	return true;
> +}
> +

This isn't a bug, but this helper answers the same question as
runfd_pidns_alive() in kernel/runfd.c, which walks pid_ns->parent using
READ_ONCE() and stops before init_pid_ns.  alloc_pid() in kernel/pid.c also
has an open-coded copy of the same loop:

    for (upid = pid->numbers + ns->level; upid >= pid->numbers; --upid)
        if (unlikely(!(upid->ns->pid_allocated & PIDNS_ADDING)))

Could these share one helper in kernel/pid.c or pid_namespace.h?  Or is
there a reason they differ in READ_ONCE() use and in whether init_pid_ns is
checked?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47474652355
--===============4011792300157996071==--

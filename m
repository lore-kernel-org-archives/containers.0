Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443317;
	b=2LvvWJIjoxZSwjgRPehovY4rHM/wSldLjmglU43JgQRhVgQBdYQv/J7CrbJmna4jvDtK
	 gw0rU41fuw1s3OwinCUCVNaLWnWCiFZ8r5szIyo2+ohqnqXOY8xYmTL7/BbkJ+aQhN1d7
	 t4ULLIcEGTwyODYOWCEL+iOFgRYzpUqw82XXaWvf6UuzvKSyRYuZJ/3nPDmP8oM4/De+L
	 0TaOk405p/DuLiACPT+oQBh57cHYdCn7pYtgGoChTBwcO3bWOfPfvjIb8u31j+nm61RNe
	 s2zxXBL74QqWxw6/BRlPHD2Ki0KOgZNvq85ZIExt30L8R6INikIUZG8f8+kJhRUb7Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443317;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=O8xqiF0VVg9uPj3R3wzS/odqshjuGRt3yACyn4BvwHk=;
	b=hO8VoBxIorUF81k4PNooAk8qk2B3Ohcs40fpDMFlp6HqlHy8wrS/022aLcfjaG5Q26oA
	 Bohr6m6gwxU/dRycH7rINGvNpODVMBWvfoRn6FXpqQNSntnClK577AEG4Sz0NF4ExqpX6
	 oDHT0AX195vwCxj86gTqBkEub6UlJeqgB1M39q0Sv8FsMcAPUwRlli+b6Ki1NfmjOkinq
	 fKOKnUVZH1D9hs96HJjnujsm1jYNnJpCGCD1vqFpqvIBEN8A5tGHyHgqdnUwcUkIQy7oL
	 Thda1CtXnjjjYbXX38OUmMvq/1UST3hLxl+5EdK/6kQCa8tHMjITAR/7y6lVow/i4kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+Aru+Jn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2804F606A322;
	Sat,  5 Dec 2026 04:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+Aru+Jn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A4DA1F00936;
	Sat,  5 Dec 2026 04:01:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443317;
	bh=O8xqiF0VVg9uPj3R3wzS/odqshjuGRt3yACyn4BvwHk=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=V+Aru+Jnk8/AFKtCnGR+t7wcfwXehtHpwDCNBRLbA74HIOaw3sAyL+gJZkD5E56LS
	 wXo9MuziwRtQq447vBew9FLyc98ZUBFUu7uZfRnRiTiWnpjdroPy+wYq2UzLYxi2gW
	 TavlHhJFmSrQrLsYpw81MYh3uGkOpX2E+5i0Gb4IGoCMfxgKl7UdkBaV/+nZxxjqx+
	 /0Ov4cLr6bd2yXLh6egjZp4Kj19Md5IdjGUhfthBo5b5hHRJK+tbMZhHM9GZl64co0
	 UzbueQfoA9Nzmx7ZzlDZmMSC/Y5VSF0D5BGoQdWmaMB3ZiVCJR9GUbcFVKgIgmpscC
	 4YGG3zs+u6Kew==
Content-Type: multipart/mixed; boundary="===============6076196915035973662=="
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <e41db4e20e7faee15715275f234dbc0e46444f0531af4cf63f0e56ff1633d68e@mail.kernel.org>
In-Reply-To: <20261205032633.1702772-24-jarkko@kernel.org>
References: <20261205032633.1702772-24-jarkko@kernel.org>
Subject: Re: [RFC PATCH v10 23/28] landlock: Enforce namespace use restrictions on run
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org,bpf@vger.kernel.org,containers@lists.linux.dev,linux-api@vger.kernel.org,linux-arch@vger.kernel.org,linux-doc@vger.kernel.org,linux-fsdevel@vger.kernel.org,linux-integrity@vger.kernel.org,linux-kernel@vger.kernel.org,linux-kselftest@vger.kernel.org,linux-mm@kvack.org,linux-security-module@vger.kernel.org,aleksa@amutable.com,alex@amutable.com,viro@zeniv.linux.org.uk,ast@kernel.org,akpm@linux-foundation.org,andrii@kernel.org,luto@amacapital.net,arnd@arndb.de,baolin.wang@linux.alibaba.com,bsegall@google.com,brauner@kernel.org,daniel@iogearbox.net,david@kernel.org,dhowells@redhat.com,dwmw2@infradead.org,dave@stgolabs.net,dietmar.eggemann@arm.com,eddyz87@gmail.com,emil@etsalapatis.com,ebiggers@kernel.org,georgia.garcia@canonical.com,giuseppe@scrivano.org,gnoack@google.com,hughd@google.com,ihor.solodrai@linux.dev,mingo@redhat.com,jmorris@namei.org,jack@suse.cz,jgg@nvidia.com,jlayton@kernel.org,jolsa@kernel.org,john.johansen@canonical.com,corbet@lwn.net,josef@toxicpand
 a.com,juri.lelli@redhat.com,kees@kernel.org,kprateek.nayak@amd.com,kpsingh@kernel.org,memxor@gmail.com,lennart@poettering.net,liam@infradead.org,manfred@colorfullife.com,martin.lau@linux.dev,matt@bobrowski.net,mgorman@suse.de,mhocko@suse.com,mic@digikod.net,rppt@kernel.org,neal@gompa.dev,oleg@redhat.com,paul@paul-moore.com,ptikhomirov@virtuozzo.com,peterz@infradead.org,rdunlap@infradead.org,serge@hallyn.com,sergeh@kernel.org,skhan@linuxfoundation.org,song@kernel.org,stephen.smalley.work@gmail.com,rostedt@goodmis.org,vschneid@redhat.com,vincent.guittot@linaro.org,yonghong.song@linux.dev,zygmunt.krynicki@canonical.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 04:01:50 +0000 (UTC)

--===============6076196915035973662==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> landlock: Enforce namespace use restrictions on run

TL;DR: Nit only: a comment in landlock ns.c refers to a run(2) syscall, but
the series defines runfd(); it probably should say runfd(2).

> diff --git a/security/landlock/ns.c b/security/landlock/ns.c
> --- a/security/landlock/ns.c
> +++ b/security/landlock/ns.c

[ ... ]

> @@ -93,10 +104,10 @@ static const struct access_masks ns_permission = {
>   * @request_type: Namespace operation reported on denial.
>   *
>   * Shared check for namespace_init (creation via clone(2), unshare(2),
> - * open_tree(2), or fsmount(2)) and namespace_install (use via setns(2)): denies
> - * when the namespace type is not in the domain's allowed set.  At allocation
> - * time @ns->ns_id is already set even though the namespace is not reachable
> - * from user space yet.
> + * open_tree(2), fsmount(2), or run(2)), namespace_install (use via
> + * setns(2)), and runfd_share / runfd_clone: denies when the namespace
> + * type is not in the domain's allowed set.  At allocation time @ns->ns_id is
> + * already set even though the namespace is not reachable from user space yet.
>   *
>   * Return: 0 if allowed, -EPERM if denied.
>   */

This isn't a bug, but there is no run(2) system call in this series.  The
syscall is runfd():

kernel/runfd.c:
    SYSCALL_DEFINE1(runfd, unsigned int, flags)

Should the comment say runfd(2) instead of run(2)?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47474652355
--===============6076196915035973662==--

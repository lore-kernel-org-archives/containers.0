Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620666;
	b=fVyh3++rYrcSQQpnPpkC2FjXmvYUAUP/11URS3/9DsnwQG3UhNF6ztm3UX9oSfWcSoR0
	 xbpuimf4oLI0/pHNL70qQPER/kv/1kkjMNYQLtTgfKBnQD2Vya+p7vRnB3zdOto25O1gA
	 xYmp7vTTKrEyEsmTzTIDjpwhbQNnOrNbG1chaBQwUj2lJskA4UAhiIGdB5SpiQysfJOa/
	 f1hSihe3lgEXVEWzS6QjCRpWPi3yChkuGI/Pmorc6paus4DdEfWsIiLC2NPSovcPDOmYR
	 vDZXTXyBS04Rhjd/eIGx3us3Jz/hWDkARrkmfyhacGtyUcMvxpgGO/pWu1TuPiZxeyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620666;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=DbHdGY2IBZbnH0WPsUE+U8DhVtrabKiWtwZ6LBe/u+8=;
	b=lyzdS2P6eAtMUPPM+mtBSGeyZOAx6v/HHqV7ZlrrxsYN9E21y0Onh7B7Nt/PEJ494dtt
	 X2d5f9YXVDoVz0Uku8a6+l9b3YS78fxBV7D7ENLxfv/xz+FEvybOtRsqunEEx2s+AjkDZ
	 a8WKoEDd7xN1E6mJfmPmhaY6A3WfgXM5/F2MOQ7nZ+Xq7LjCW+rz9aQfvBy4eFYlTVkWS
	 lunqd8vkj80zq0QoJUmsL3to59VKPGn4D40XzTiru6GFZn5+QoLARVi4QpxmyOw5SvE5a
	 6fJgGJC1dU4OrEFxQqiHr3UoDwRPomUP4kcp8nnj9n0bMegEIMRV/B5IfdGDSDH1+Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJcPesGG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A93606A31D;
	Mon,  7 Dec 2026 05:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJcPesGG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDA431F00936;
	Mon,  7 Dec 2026 05:17:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620666;
	bh=DbHdGY2IBZbnH0WPsUE+U8DhVtrabKiWtwZ6LBe/u+8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=gJcPesGGVNlBtsu/jiVIJ9h1DbAJS27SPSw/xQtGy2Y1jmH3HgBCAxSXdWGIHhwKE
	 Ah24yKeVY12R1UoPd7Z/1GbBZGGufDRVMRbQDeyeV7+cZlaQD0YoNzaxtP4k95AeDb
	 u2igoB1nHdm3Bp9almg3yNgq/utRAFfvPDgkBP2IGPfIaCjS70jQ79xanWg+kkTWlN
	 aU53TeRL8UMTbyGCeaYMZcMl1NpWxLHMRtkTpATos9Zda65tAM0ZhsJJTezz2hZ7sJ
	 GHZbyBCyzo5T7hmiZjO9doTsD4e7NgiSJRn3LnwSMKpp3HexnzAc6D2jrqN8SW2vvV
	 ITQU/EMJYz4JA==
Content-Type: multipart/mixed; boundary="===============1078793865402974142=="
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <deccdfe7fb23e403e7300eedf562c01e3f8600781bf4caf51ea9ab18e0b43f7b@mail.kernel.org>
In-Reply-To: <20261207044042.3902629-26-jarkko@kernel.org>
References: <20261207044042.3902629-26-jarkko@kernel.org>
Subject: Re: [RFC PATCH v11 25/29] security: Mediate run creation and entry
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org,bpf@vger.kernel.org,containers@lists.linux.dev,linux-api@vger.kernel.org,linux-arch@vger.kernel.org,linux-doc@vger.kernel.org,linux-fsdevel@vger.kernel.org,linux-integrity@vger.kernel.org,linux-kernel@vger.kernel.org,linux-kselftest@vger.kernel.org,linux-mm@kvack.org,linux-security-module@vger.kernel.org,aleksa@amutable.com,alex@amutable.com,viro@zeniv.linux.org.uk,ast@kernel.org,akpm@linux-foundation.org,andrii@kernel.org,luto@amacapital.net,arnd@arndb.de,baolin.wang@linux.alibaba.com,bsegall@google.com,brauner@kernel.org,daniel@iogearbox.net,david@kernel.org,dhowells@redhat.com,dwmw2@infradead.org,dave@stgolabs.net,dietmar.eggemann@arm.com,eddyz87@gmail.com,emil@etsalapatis.com,ebiggers@kernel.org,georgia.garcia@canonical.com,giuseppe@scrivano.org,gnoack@google.com,hughd@google.com,ihor.solodrai@linux.dev,mingo@redhat.com,jmorris@namei.org,jack@suse.cz,jgg@nvidia.com,jlayton@kernel.org,jolsa@kernel.org,john.johansen@canonical.com,corbet@lwn.net,josef@toxicpand
 a.com,juri.lelli@redhat.com,kees@kernel.org,kprateek.nayak@amd.com,kpsingh@kernel.org,memxor@gmail.com,lennart@poettering.net,liam@infradead.org,manfred@colorfullife.com,martin.lau@linux.dev,matt@bobrowski.net,mgorman@suse.de,mhocko@suse.com,mic@digikod.net,rppt@kernel.org,neal@gompa.dev,oleg@redhat.com,paul@paul-moore.com,ptikhomirov@virtuozzo.com,peterz@infradead.org,rdunlap@infradead.org,serge@hallyn.com,sergeh@kernel.org,skhan@linuxfoundation.org,song@kernel.org,stephen.smalley.work@gmail.com,rostedt@goodmis.org,vschneid@redhat.com,vincent.guittot@linaro.org,yonghong.song@linux.dev,zygmunt.krynicki@canonical.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 05:17:39 +0000 (UTC)

--===============1078793865402974142==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> security: Mediate run creation and entry

TL;DR: Nit only: the runfd_put()/runfd_free() split and err_put rename in
kernel/runfd.c may be unnecessary for the new LSM hooks; consider a separate
patch or explain it in the changelog.

> diff --git a/kernel/runfd.c b/kernel/runfd.c
> --- a/kernel/runfd.c
> +++ b/kernel/runfd.c
> @@ -98,11 +98,8 @@ struct run {
>  	enum runfd_state	state;
>  };
>  
> -static void runfd_put(struct run *c)
> +static void runfd_free(struct run *c)
>  {
> -	if (!c || !refcount_dec_and_test(&c->usage))
> -		return;
> -
>  	if (c->ns)
>  		put_nsproxy(c->ns);
>  	if (c->init_pid)
> @@ -114,6 +111,14 @@ static void runfd_put(struct run *c)
>  	kfree(c);
>  }
>  
> +static void runfd_put(struct run *c)
> +{
> +	if (!c || !refcount_dec_and_test(&c->usage))
> +		return;
> +
> +	runfd_free(c);
> +}

[ ... ]

> -err_put:
> -	runfd_put(c);
> +err_free:
> +	runfd_free(c);
>  	return ERR_PTR(ret);
>  }

this isn't a bug, but is the runfd_put()/runfd_free() split and the
err_put -> err_free rename needed for the new hook?

The old err_put path appears to handle a security_runfd_alloc() failure the
same way.  Could the refactor go in its own patch, or could the changelog
say why it is here?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47752458542
--===============1078793865402974142==--

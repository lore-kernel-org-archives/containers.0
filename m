Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620675;
	b=hjDrTKmY70mSdTIkvrodVixdQ8nfJkbTVy1wMyFzmSICAtLM+fYYcMoo6U3QKm7YX0OL
	 g9dByoCcQWecVCVRXCosxa4nkn0JWw7vOoW3BmnQ3Lx4Gt+3bQiQTzj90S+2C6XkUHAU6
	 TMbRvs3isH0dO1oyLoqAbeOTLYfebCzRSD7dsRiNdVKrrXeOEoG8IJ9ufJmekprS4lQTO
	 oOVQdIwR+CWRjJ+vJIw23tExY9JNryLEN9/1RuEbGgnG0qI4g72uRoyrMJKmBDYxamGXU
	 zBknb8YeMxps1T6+KU7qAEulCtuXKVf/PgnrVEhZorNJQlV2NwqazeY58GPl89s7u5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620675;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=prU4QalC8do4bY8RJm97ARMzRCb+M2fOYVywC7jnAx4=;
	b=osU7mUJ+wCk9ZSYjzCkrS7iCQ/q8SRUJcPLynHAhhyZKKi3tusg+LsI6Zh14ynOEJIwf
	 Dn9ARtMP8hNDJcnesKnMgY+gos/VhwJjx//946qhlhtZzGxXRwqJfbw23Igrt/ppHr8Ij
	 /5+V7cdJyOQo1Rnb4xqbyM0IfRJorKZ2W1+cIiulgxa4/EEecVJLcdndSQQ8sHZPy5sCW
	 mSufzYh1Ap+HQtoeK9OEz3i5HA+w2dW/jO/1nhEvLhq1QALunBo95k5wa8dLcrCdMQVEh
	 vQAB0evC1aDO4a9AIjiWad1Zo+FI7UPr9MTR8NaYCupByfgAbbqcYiGpU22vQraTrhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmjZhRTl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE8C606A31D;
	Mon,  7 Dec 2026 05:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmjZhRTl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14F9B1F00A14;
	Mon,  7 Dec 2026 05:17:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620674;
	bh=prU4QalC8do4bY8RJm97ARMzRCb+M2fOYVywC7jnAx4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=cmjZhRTl8AwlY4z1kglWmn8AfvvwCiRewxocsPhoG/MmK/RoRxrCMos46Bbg2oR/D
	 paDrBuSN4Kna+IvGxWH/BiXOnskuz1U2cXAf8ywmlCU0/3gxYTTDpltio/TmM9UD38
	 OiwJGjv0luZxPkj1XoWPhPlWQLUhTpn99AZHwb7sEFdbsNkpWgi7HRYOa4BRNlaAc6
	 nkvt+WFc5XRKmxelXs6Dzt46HW6lzsjo0NYbFF6/oD1o7cmzuN1oBuAWDsE1g6Fxmk
	 tL47/dXpcU4imvCaQYCA4Yg28IIts8oPYLclEzZUFcl66ZupyWL5ZotaWgQ1CMkNAu
	 t7NWdMtEp5nnA==
Content-Type: multipart/mixed; boundary="===============3765839995230791532=="
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <3cf2886caf7fb3e956d6c4e1f9561de52a43279f386f61111e0c7c20df1037bb@mail.kernel.org>
In-Reply-To: <20261207044042.3902629-13-jarkko@kernel.org>
References: <20261207044042.3902629-13-jarkko@kernel.org>
Subject: Re: [RFC PATCH v11 12/29] landlock: Use the common namespace use hook
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org,bpf@vger.kernel.org,containers@lists.linux.dev,linux-api@vger.kernel.org,linux-arch@vger.kernel.org,linux-doc@vger.kernel.org,linux-fsdevel@vger.kernel.org,linux-integrity@vger.kernel.org,linux-kernel@vger.kernel.org,linux-kselftest@vger.kernel.org,linux-mm@kvack.org,linux-security-module@vger.kernel.org,aleksa@amutable.com,alex@amutable.com,viro@zeniv.linux.org.uk,ast@kernel.org,akpm@linux-foundation.org,andrii@kernel.org,luto@amacapital.net,arnd@arndb.de,baolin.wang@linux.alibaba.com,bsegall@google.com,brauner@kernel.org,daniel@iogearbox.net,david@kernel.org,dhowells@redhat.com,dwmw2@infradead.org,dave@stgolabs.net,dietmar.eggemann@arm.com,eddyz87@gmail.com,emil@etsalapatis.com,ebiggers@kernel.org,georgia.garcia@canonical.com,giuseppe@scrivano.org,gnoack@google.com,hughd@google.com,ihor.solodrai@linux.dev,mingo@redhat.com,jmorris@namei.org,jack@suse.cz,jgg@nvidia.com,jlayton@kernel.org,jolsa@kernel.org,john.johansen@canonical.com,corbet@lwn.net,josef@toxicpand
 a.com,juri.lelli@redhat.com,kees@kernel.org,kprateek.nayak@amd.com,kpsingh@kernel.org,memxor@gmail.com,lennart@poettering.net,liam@infradead.org,manfred@colorfullife.com,martin.lau@linux.dev,matt@bobrowski.net,mgorman@suse.de,mhocko@suse.com,mic@digikod.net,rppt@kernel.org,neal@gompa.dev,oleg@redhat.com,paul@paul-moore.com,ptikhomirov@virtuozzo.com,peterz@infradead.org,rdunlap@infradead.org,serge@hallyn.com,sergeh@kernel.org,skhan@linuxfoundation.org,song@kernel.org,stephen.smalley.work@gmail.com,rostedt@goodmis.org,vschneid@redhat.com,vincent.guittot@linaro.org,yonghong.song@linux.dev,zygmunt.krynicki@canonical.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 05:17:48 +0000 (UTC)

--===============3765839995230791532==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> landlock: Use the common namespace use hook

TL;DR: Nit only: a selftest comment in ns_test.c still refers to the removed
hook_namespace_install(); it may need updating to hook_namespace_use().

> diff --git a/tools/testing/selftests/landlock/ns_test.c b/tools/testing/selftests/landlock/ns_test.c
> --- a/tools/testing/selftests/landlock/ns_test.c
> +++ b/tools/testing/selftests/landlock/ns_test.c
> @@ -768,10 +768,9 @@ TEST_F(ns_create, clone3)
>  }
>  
>  /*
> - * setns exercises the namespace install path: validate_ns() ->
> - * security_namespace_install() -> hook_namespace_install().  This is a
> - * different LSM hook than creation, so it must be tested separately for each
> - * type.
> + * setns exercises the common namespace use hook via
> + * security_namespace_install().  This is a different LSM hook than creation,
> + * so it must be tested separately for each type.

[ ... ]

This isn't a bug, but the comment above TEST_F(setns_cross_process, setns)
in the same file still refers to the removed function:

 * hook_namespace_install() in security/landlock/ns.c), so per-type variants
 * would not exercise different code paths.

Should this now say hook_namespace_use() (or check_ns_type())?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47752458542
--===============3765839995230791532==--

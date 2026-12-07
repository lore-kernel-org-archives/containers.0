Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620691;
	b=e/P0LVein7B1tnC8eeJFKBES8jVk3xWodlTqU3+zSJoTr/I2DHLZcbb/4WfHUM1ARvxw
	 nJ24nP+fFoU+LIHR2lx+j0MbirZNQLZuhzXXKHrNLMM3ptmSdw3L/q2mR0r58aFdNXsTK
	 m7GBlZR96vxmei6px7MSRpe70mLlzJOz8TABnK8P/3ycQMvC7ejh089OteN9DKOf4HXSc
	 uPKGLEyXEskmHlxKuzPWTiFYj9Yt5OFVkpuvV06EF/xwZhshwjSn0oVyliwpmGmY8pN7/
	 VYlwA42sIGI0YatJ6/RtzKUJLTHEL35r5xWsXy68NmNhq1Dc7q/4Sd5YTxZZcXscoQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620691;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=uEVfAcrIiWSDzFxGKaOUd6OaCy+SoW0Y/AD+F3z/pdA=;
	b=l4lWMLYS3++cqBvpyUzum4ss1JHaRIgz+Tcw2DOlKccKk03Zu5C6ErSNrX5u3roFxfkz
	 x1jai8ggIkKSF6AXY+xGcRc0w2GqOhSQvBwpb6up35uIAdobsS9IDjx7udnDcVhQzHKYV
	 496g6WvS1juJJXrgFn4Stk32OhOpMlp7XLZme4Rsw6xlqez7XHN2Eu10nnXRwJowW9Nxm
	 BRlRdn5l/VNaEJ8bHWvK0MtjUOvd1KkbWrxmrMK7Xor5X3vYefkzwGqviLZ27wxXVqMxf
	 Rd4BJ1Bk1OvRTb8I3OfdmvXjex5KmpTwHFxEnnVjh/Ku1ZE19nD7aDnowPjjH17qT1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhDqWIvs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D655606A31D;
	Mon,  7 Dec 2026 05:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhDqWIvs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63F6B1F0093B;
	Mon,  7 Dec 2026 05:18:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620690;
	bh=uEVfAcrIiWSDzFxGKaOUd6OaCy+SoW0Y/AD+F3z/pdA=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=GhDqWIvsOM6c8ukxqW/eVEFbm/nAfLx2SdVn8NTYmi9MXHVxTYSYHJddQYgu9MAzE
	 YITA88AirFrOUoKQmGqcuFVTaxC2Oh30BWfLNWuNQKzs4imZPh7vB0phveWhid5S7/
	 pgFMLfAxiupcUmVFpstiAEWX22HwkP/rpCkAvDJWX/khkMBBDauzglyHX2wlDqRVUh
	 LdXxo4Ip+hxvDK8V54t/zNX00VDKnzEU7NlU0/SbVDirPSfcuOl2II9rBRCHFPhrU2
	 SJQMeg7Fm5HTYFvB4hPz+ArcxMYJbfZKEKswjop/1CqLcjCTNanj35yoYiy15vWTEb
	 q5xggTD4vPKTQ==
Content-Type: multipart/mixed; boundary="===============5323952123942527360=="
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <d0a936c095bfae61335f8c33b97f1f704e981f31b5a7942cab21da8e1f6857aa@mail.kernel.org>
In-Reply-To: <20261207044042.3902629-29-jarkko@kernel.org>
References: <20261207044042.3902629-29-jarkko@kernel.org>
Subject: Re: [RFC PATCH v11 28/29] docs: Include runfd kernel-doc in the userspace API manual
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org,bpf@vger.kernel.org,containers@lists.linux.dev,linux-api@vger.kernel.org,linux-arch@vger.kernel.org,linux-doc@vger.kernel.org,linux-fsdevel@vger.kernel.org,linux-integrity@vger.kernel.org,linux-kernel@vger.kernel.org,linux-kselftest@vger.kernel.org,linux-mm@kvack.org,linux-security-module@vger.kernel.org,aleksa@amutable.com,alex@amutable.com,viro@zeniv.linux.org.uk,ast@kernel.org,akpm@linux-foundation.org,andrii@kernel.org,luto@amacapital.net,arnd@arndb.de,baolin.wang@linux.alibaba.com,bsegall@google.com,brauner@kernel.org,daniel@iogearbox.net,david@kernel.org,dhowells@redhat.com,dwmw2@infradead.org,dave@stgolabs.net,dietmar.eggemann@arm.com,eddyz87@gmail.com,emil@etsalapatis.com,ebiggers@kernel.org,georgia.garcia@canonical.com,giuseppe@scrivano.org,gnoack@google.com,hughd@google.com,ihor.solodrai@linux.dev,mingo@redhat.com,jmorris@namei.org,jack@suse.cz,jgg@nvidia.com,jlayton@kernel.org,jolsa@kernel.org,john.johansen@canonical.com,corbet@lwn.net,josef@toxicpand
 a.com,juri.lelli@redhat.com,kees@kernel.org,kprateek.nayak@amd.com,kpsingh@kernel.org,memxor@gmail.com,lennart@poettering.net,liam@infradead.org,manfred@colorfullife.com,martin.lau@linux.dev,matt@bobrowski.net,mgorman@suse.de,mhocko@suse.com,mic@digikod.net,rppt@kernel.org,neal@gompa.dev,oleg@redhat.com,paul@paul-moore.com,ptikhomirov@virtuozzo.com,peterz@infradead.org,rdunlap@infradead.org,serge@hallyn.com,sergeh@kernel.org,skhan@linuxfoundation.org,song@kernel.org,stephen.smalley.work@gmail.com,rostedt@goodmis.org,vschneid@redhat.com,vincent.guittot@linaro.org,yonghong.song@linux.dev,zygmunt.krynicki@canonical.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 05:18:04 +0000 (UTC)

--===============5323952123942527360==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> docs: Include runfd kernel-doc in the userspace API manual

TL;DR: Documentation nit: the runfd page's devpts note, "Never reserves ptys
for the host", reads as the opposite of the actual behaviour, where run-bound
devpts cannot use the host-reserved ptys.

> diff --git a/Documentation/userspace-api/runfd.rst b/Documentation/userspace-api/runfd.rst
> new file mode 100644
> --- /dev/null
> +++ b/Documentation/userspace-api/runfd.rst

[ ... ]

> +==========  ==========================================================
> +Filesystem  Notes
> +==========  ==========================================================
> +tmpfs
> +ramfs
> +devpts      Never reserves ptys for the host. ``ptmx`` is owned by root
> +            of the run, if mapped. ``uid=`` and ``gid=`` must be mapped
> +            in the run.

Is "Never reserves ptys for the host" the intended meaning?

devpts_init_fs_context() never sets mount_opts.reserve for a run-bound
instance:

    if (fc->purpose == FS_CONTEXT_FOR_MOUNT &&
        !fc->run_bound &&
        fc->user_ns == &init_user_ns &&
        current->nsproxy->mnt_ns == init_task.nsproxy->mnt_ns)
            fsi->mount_opts.reserve = true;

and devpts_new_index() then limits such an instance to
pty_limit - pty_reserve:

    if (atomic_inc_return(&pty_count) >= (pty_limit -
                      (fsi->mount_opts.reserve ? 0 : pty_reserve)))
            goto out;

So a run-bound devpts always leaves kernel.pty.reserve ptys available to
instances mounted from the initial mount namespace.  Read literally, the
note says the run's devpts does not keep any ptys reserved for the host.

Would wording such as "Cannot use the ptys reserved for the host
(kernel.pty.reserve)" describe the behaviour more accurately?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47752458542
--===============5323952123942527360==--

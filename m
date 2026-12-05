Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443334;
	b=5XB78g7uw6GBPm7unkRRWEj20jz/z753crZxkYf8q/SrhWI614UdYAlVNc7p3Ql+kTRd
	 WnxRkn8IuRKRVyrtL8PUAgPdxT+vxPWCC+4b8YVWS8KumU26+vgCye99ujp3EekDaS1qc
	 ZQlqRkTSwpPVvF7TQdA8ghpwFuFuiv3aueoBu5EQN6LfYnfE2m/GNskRMQQLQMd31fG4/
	 O+/+L0oo2ZhThSGM+VqN2ZmgnGysA7ZmU5ij0TQOOm6q1g6E3OIRVVwUZRw95Ga0aieax
	 0NkMVwy2aYVnTuVoSozPr3ahANS1QSH1zePBMGxKUKBzn7LXSRJTmS4dpPM0ZLFBzRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443334;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=FqxQxEwgwQILhDgSZPjFMBxYXD5jQqHdp4YmsPTnYfk=;
	b=sS50u+OSonEzLeqAH+LlnynJLlGvgfGhW/elNXBEesya6L75xvc5/1XEbC//IUG5akev
	 X9X6QUbk1CscvNCpIN/C/r9rTAe+lF1/Ns5g8wVZeerTWx89eFAUhSMqX2ka7oGySd9PL
	 bkkowx4e76sGmlOLNK0pKHbK2DmGYwnc0QNISESf0fSalXa2vxjSn4I3Q05pv2Py1P6U4
	 ELs9wvrnyaVfMeAW8y+wk2aZMy6Vvi3BuaZEwZ8fqfvw4/PwWwUFqFSA9WqPmWiue/Cvw
	 TnJUfvIHjLO82c/8pJ29wNigyqszXjep3jcTutk5T8qNakr2BzD82Om9LgHaa/O6KXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIfuUFtt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C6A606A680;
	Sat,  5 Dec 2026 04:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIfuUFtt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 327171F00936;
	Sat,  5 Dec 2026 04:02:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443333;
	bh=FqxQxEwgwQILhDgSZPjFMBxYXD5jQqHdp4YmsPTnYfk=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=IIfuUFttOQIF5tGbcgkkVU4DtPCrWE5lcQobcLcwIJNQlrikqNcX9X9xhgQMW7o/E
	 t7StJNlukEbgQt5J3MxPnrr7JBPQKa3uaHX3MvB0sK4JAT0dvPGmPK2NwySL+v7bD2
	 mdTp+6h0/pd/ByO6xsXm7CoQC0cSThGHEp48iHXJtqX+9SuMpTJQYpWOXgkNrTiftg
	 P2ptyDdFwdcJnhoPrilhyQPBzNHHjXIBcghHZkZYTl4gGFVC34HOOKFtblXjC75goY
	 QoT9Eql+dpphCIr5JTMmARz4+FwTGu6Ujhb0WW6DFRLdzdaCkEdvqcuthHkwvIS3Xp
	 tL62hTlclm2OQ==
Content-Type: multipart/mixed; boundary="===============4419010850197912708=="
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <39687f179d8806308073603f9003eabd03b0196be602d60c89b1a58ebca2d6e0@mail.kernel.org>
In-Reply-To: <20261205032633.1702772-23-jarkko@kernel.org>
References: <20261205032633.1702772-23-jarkko@kernel.org>
Subject: Re: [RFC PATCH v10 22/28] security: Add run LSM hooks
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org,bpf@vger.kernel.org,containers@lists.linux.dev,linux-api@vger.kernel.org,linux-arch@vger.kernel.org,linux-doc@vger.kernel.org,linux-fsdevel@vger.kernel.org,linux-integrity@vger.kernel.org,linux-kernel@vger.kernel.org,linux-kselftest@vger.kernel.org,linux-mm@kvack.org,linux-security-module@vger.kernel.org,aleksa@amutable.com,alex@amutable.com,viro@zeniv.linux.org.uk,ast@kernel.org,akpm@linux-foundation.org,andrii@kernel.org,luto@amacapital.net,arnd@arndb.de,baolin.wang@linux.alibaba.com,bsegall@google.com,brauner@kernel.org,daniel@iogearbox.net,david@kernel.org,dhowells@redhat.com,dwmw2@infradead.org,dave@stgolabs.net,dietmar.eggemann@arm.com,eddyz87@gmail.com,emil@etsalapatis.com,ebiggers@kernel.org,georgia.garcia@canonical.com,giuseppe@scrivano.org,gnoack@google.com,hughd@google.com,ihor.solodrai@linux.dev,mingo@redhat.com,jmorris@namei.org,jack@suse.cz,jgg@nvidia.com,jlayton@kernel.org,jolsa@kernel.org,john.johansen@canonical.com,corbet@lwn.net,josef@toxicpand
 a.com,juri.lelli@redhat.com,kees@kernel.org,kprateek.nayak@amd.com,kpsingh@kernel.org,memxor@gmail.com,lennart@poettering.net,liam@infradead.org,manfred@colorfullife.com,martin.lau@linux.dev,matt@bobrowski.net,mgorman@suse.de,mhocko@suse.com,mic@digikod.net,rppt@kernel.org,neal@gompa.dev,oleg@redhat.com,paul@paul-moore.com,ptikhomirov@virtuozzo.com,peterz@infradead.org,rdunlap@infradead.org,serge@hallyn.com,sergeh@kernel.org,skhan@linuxfoundation.org,song@kernel.org,stephen.smalley.work@gmail.com,rostedt@goodmis.org,vschneid@redhat.com,vincent.guittot@linaro.org,yonghong.song@linux.dev,zygmunt.krynicki@canonical.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 04:02:07 +0000 (UTC)

--===============4419010850197912708==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> security: Add run LSM hooks

TL;DR: Design question only: no LSM in the series sets lbs_runfd, so the
per-run security blob handling (alloc/free) looks unused. Could it wait until
a module needs it?

> diff --git a/security/security.c b/security/security.c
> --- a/security/security.c
> +++ b/security/security.c

[ ... ]

> +int security_runfd_alloc(struct run *run, unsigned int flags)
> +{
> +	int rc;
> +
> +	rc = lsm_blob_alloc(&run->security, blob_sizes.lbs_runfd,
> +			    GFP_KERNEL);
> +	if (unlikely(rc))
> +		return rc;
> +

This isn't a bug, but is there an LSM that will set .lbs_runfd?

No LSM in this series sets it (Landlock only registers runfd_share and
runfd_clone, and BPF LSM does not use composite blobs), so
blob_sizes.lbs_runfd stays 0 and run->security stays NULL.

Could the run->security blob handling (lbs_runfd, lsm_blob_alloc() here,
the kfree() in security_runfd_free()) wait until a module needs per-run
state?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47474652355
--===============4419010850197912708==--

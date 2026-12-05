Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442785;
	b=x2DC+sbw4ejscw6CdLDOA3g2R4XK8A5vBgbGvmPj8dZjXHgx3u/Q917yVB/o2/0G2bd4
	 a+uSBnrxo2SYT4ibFG9/ZI4YQbRa1Ru99KO12SP7MUdWvN6yzjlLTXvYw99ITiEmxGi3r
	 8lwFnPdJKXamWQC3iGrodOQd8MrZJ1c8MA9smk2kUW3Nzi4r9Ug2X/6/cpzaHD3BxDpHw
	 2TAWbDjZCRiDWZ0z+PIZ88Pqn8O791Tpy6IdgOAxsOrrkv+uCtzzx+6soFAiDWKgn3N8z
	 4IAHOMZ7Z7o3Xqf3ZTpmlv2pCMpyg441Jyu8IDSyhr93hwK4DX1XJY9TN9hlZDpDHgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442785;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=lAH189zvweuQFybAfrqLHL+FxPL3WvHbqYrp9/delAU=;
	b=zdbCZe6sdUACGPgjDe7z1BGbRUm23d5fKwOGTw612BaTeXxekEVH+yDVPcJRT3wVcfOK
	 qRvlCXhTWi1JkFLcj16etCKeyIQ11W5P3ufYmmF4zEPKtNwrxPUyB04xeoLOJEYxUY826
	 zdvB0pLo5l0cl7NFj6UiBDKdsoyNAjqhm3Y53CGtoOebfr3lzqeMuBTQ8RIMf8UdfJRma
	 UijmKbHl6K3BB/fXCipBDPD25sTwGLDJ/fOcBIXDtgxKRGmCOvwm4+/dm/r0eQHAiED8I
	 Ll7QFdaEHstzxns8OxBpjOA9OxweIy8GDnHyNTzdmEM7MHFuqzTPJDW/2aywPGyHCqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcitjWlg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C59D0606A322;
	Sat,  5 Dec 2026 03:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcitjWlg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E49C1F00936;
	Sat,  5 Dec 2026 03:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796442785;
	bh=lAH189zvweuQFybAfrqLHL+FxPL3WvHbqYrp9/delAU=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=UcitjWlgDTpSBeIOitb095u2vu+KcMtAwYEtpRrDgdMLEKdb8GqgG1gTA1/pbzKKH
	 VKF/Qp6xQgzjA7ga9sAGLcz2t2wvpUvn8sQsFIGPw3inEZJxC1sqyM4kpIAWRX9ycd
	 o6vaEDBY2C6cUi2+rZIAnr4jmbnJ7IL0rcNnpU90HLnhg5DeFaVkK09uwDHQRIvS1s
	 7wEJr0/prYpHVUO+9RB2trEfMXnjYKcYTBHQvos4xF8R/7MslFn7xnGz5fV7fvvIZF
	 EFm0i7D/S21o6e+68/fZl4468gluy7g2YqgEQwEvpeekmIrlMrWXE+AhNzCP3AJWkK
	 2lOgZ+ZmfqTMw==
Content-Type: multipart/mixed; boundary="===============1338737120893096628=="
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <a679d457866ff79e81c4e12b19c7994d98604fef846acef678ffee3c2e6fa0ca@mail.kernel.org>
In-Reply-To: <20261205032633.1702772-27-jarkko@kernel.org>
References: <20261205032633.1702772-27-jarkko@kernel.org>
Subject: Re: [RFC PATCH v10 26/28] ioctl: Register the runfd ioctl range
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org,bpf@vger.kernel.org,containers@lists.linux.dev,linux-api@vger.kernel.org,linux-arch@vger.kernel.org,linux-doc@vger.kernel.org,linux-fsdevel@vger.kernel.org,linux-integrity@vger.kernel.org,linux-kernel@vger.kernel.org,linux-kselftest@vger.kernel.org,linux-mm@kvack.org,linux-security-module@vger.kernel.org,aleksa@amutable.com,alex@amutable.com,viro@zeniv.linux.org.uk,ast@kernel.org,akpm@linux-foundation.org,andrii@kernel.org,luto@amacapital.net,arnd@arndb.de,baolin.wang@linux.alibaba.com,bsegall@google.com,brauner@kernel.org,daniel@iogearbox.net,david@kernel.org,dhowells@redhat.com,dwmw2@infradead.org,dave@stgolabs.net,dietmar.eggemann@arm.com,eddyz87@gmail.com,emil@etsalapatis.com,ebiggers@kernel.org,georgia.garcia@canonical.com,giuseppe@scrivano.org,gnoack@google.com,hughd@google.com,ihor.solodrai@linux.dev,mingo@redhat.com,jmorris@namei.org,jack@suse.cz,jgg@nvidia.com,jlayton@kernel.org,jolsa@kernel.org,john.johansen@canonical.com,corbet@lwn.net,josef@toxicpand
 a.com,juri.lelli@redhat.com,kees@kernel.org,kprateek.nayak@amd.com,kpsingh@kernel.org,memxor@gmail.com,lennart@poettering.net,liam@infradead.org,manfred@colorfullife.com,martin.lau@linux.dev,matt@bobrowski.net,mgorman@suse.de,mhocko@suse.com,mic@digikod.net,rppt@kernel.org,neal@gompa.dev,oleg@redhat.com,paul@paul-moore.com,ptikhomirov@virtuozzo.com,peterz@infradead.org,rdunlap@infradead.org,serge@hallyn.com,sergeh@kernel.org,skhan@linuxfoundation.org,song@kernel.org,stephen.smalley.work@gmail.com,rostedt@goodmis.org,vschneid@redhat.com,vincent.guittot@linaro.org,yonghong.song@linux.dev,zygmunt.krynicki@canonical.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 03:52:59 +0000 (UTC)

--===============1338737120893096628==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> ioctl: Register the runfd ioctl range

TL;DR:
- Possible misaligned ioctl-number.rst row may trigger a Sphinx docs build
  warning or error
- Commit message ioctl names don't match the header (RUNFS_GET_NFSD vs
  RUNFD_GET_NSFD)

>     ioctl: Register the runfd ioctl range
>
>     Reserve ioctl magic 0xB9, sequence numbers 0x00 through 0x0F, for
>     RUNFS_GET_NFSD and RUNFS_SHARE_NFSD.
>
>     Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

This isn't a bug, but the ioctl names look wrong here.
include/uapi/linux/runfd.h defines RUNFD_GET_NSFD and RUNFD_SHARE_NSFD, not
RUNFS_GET_NFSD and RUNFS_SHARE_NFSD.  Could the commit message use the
names from the header?

> diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documentation/userspace-api/ioctl/ioctl-number.rst
> --- a/Documentation/userspace-api/ioctl/ioctl-number.rst
> +++ b/Documentation/userspace-api/ioctl/ioctl-number.rst

[ ... ]

> @@ -385,6 +385,7 @@ Code  Seq#    Include File                                             Comments
>  0xB8  01-02  uapi/misc/mrvl_cn10k_dpi.h                                Marvell CN10K DPI driver
>  0xB8  all    uapi/linux/mshv.h                                         Microsoft Hyper-V /dev/mshv driver
>                                                                         <mailto:linux-hyperv@vger.kernel.org>
> +0xB9  00-0F  uapi/linux/runfd.h                                       runfd uAPI

Is the Comments column aligned here?  "runfd uAPI" starts one column to the
left of the Comments text in the neighbouring rows, which puts it in the
blank margin between the columns of this simple table.

docutils can report "Text in column margin" for such a row, which would
turn into a warning or error in the Sphinx documentation build.

Could one space be added before "runfd uAPI" so it lines up with the
other rows?

>  0xBA  00-0F  uapi/linux/liveupdate.h                                   Pasha Tatashin
>                                                                         <mailto:pasha.tatashin@soleen.com>


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47474652355
--===============1338737120893096628==--

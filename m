Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621323;
	b=tduVCvXYpSeIcMUzeVtohh+5ZjQE9smLCKzd5e7gw/xBXyzPZ53RhSCDQaHklO6SN0u3
	 3DqUkyfbS7UqWfacVJFjlTKD2LomBtZyRnS4ev6IP57eluPJ4aIoMDI7tGVdXZZQ6Rt++
	 WEdrSJn3bCmzAzIoumdGdWO75xnLePFHIS7yhVBJt8cFkLA3mBI8DCQ4caXvoXXNgWc8P
	 oqXXIzU78Y/Gg4/af0wRZmj9fYsRhNPldu6/Ol1ltggD08vcvm6iI+O8bZE9zXpR6bMdu
	 q25p70c6vaShgVTiQPXEGeTGpApdsZmnLdT8tVbQPTyykMr6mtcfieZlrZVxoU36Z0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621323;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=PBvZWE7MSOpIFH61kGdAmiRLPd2g6sQjw7aP6O5p7EM=;
	b=vDw4K5hYz7MVR0JgsOvfu023knQtrRqKpxJPAz6I15OHx7KwikWwqVAYJSbgOPQyeaHr
	 iyVKtM3TxVB/XDeHCFbKQfQEM51M9qXXVHmi9IbxZNtilg9KFOKvvh51J7LT2A6Fjw0fg
	 Grs+0JWnBAyiMpnAueY33T1Z01hTMqHjutPf0W9kaAKBKWWDWK05mQdHXmwZqvwVH7Zfb
	 1puf9eXpER5i1k/QiE8GrgHLkBeWaDvzBcRQ4e6Xk1vI1Q0xpR9NWtj2Q6NnjDjiV7oyK
	 VRHVhe2OVzuMhuW25/ZfVVsbj+CyCq+Y9j3bYQBP9HL+lZX/o5QBWau6X+4/lvIroLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gti6E/ge";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C16A606A31D;
	Mon,  7 Dec 2026 05:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gti6E/ge
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA9731F0093B;
	Mon,  7 Dec 2026 05:28:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796621323;
	bh=PBvZWE7MSOpIFH61kGdAmiRLPd2g6sQjw7aP6O5p7EM=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=gti6E/ge2X1yAfhpbNe+2mA0vUJ5J6chgt03YPUN5eEY5q+4mY91M/KPefEWx7xQC
	 ZiP+PNQU1V1KB7/q+30onLgisOhlrzeuBGwt7bcRuV3iHbB0H/VjZofNK22cv9tTaf
	 6nMwprX5J4WpvNvZihW0ABp0v+1jFipb4nlLURiAbdY7vNLAiqZ+eZuSsRqCKDukZ3
	 DqQtbxU2dMuHzFN6+se5ylX4ufrB6TSyQRq6eU0GMhanR8eXB17dbc5F1p0czhHn/u
	 EPZDIdhqLafqqSzVy7/4NYM58bXZLgeVFCoMOWnZMVm+fbFRPpxFe+GxeHHuAnlQwh
	 j6suSeLeXMIzQ==
Content-Type: multipart/mixed; boundary="===============2141725060935679485=="
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <c1d63fa94ef4dce1fd56e8d0dacd860b023aded5c04292b4c98556d77e4ca515@mail.kernel.org>
In-Reply-To: <20261207044042.3902629-6-jarkko@kernel.org>
References: <20261207044042.3902629-6-jarkko@kernel.org>
Subject: Re: [RFC PATCH v11 05/29] mount: Support MOVE_MOUNT_T_MNTNS in move_mount()
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org,bpf@vger.kernel.org,containers@lists.linux.dev,linux-api@vger.kernel.org,linux-arch@vger.kernel.org,linux-doc@vger.kernel.org,linux-fsdevel@vger.kernel.org,linux-integrity@vger.kernel.org,linux-kernel@vger.kernel.org,linux-kselftest@vger.kernel.org,linux-mm@kvack.org,linux-security-module@vger.kernel.org,aleksa@amutable.com,alex@amutable.com,viro@zeniv.linux.org.uk,ast@kernel.org,akpm@linux-foundation.org,andrii@kernel.org,luto@amacapital.net,arnd@arndb.de,baolin.wang@linux.alibaba.com,bsegall@google.com,brauner@kernel.org,daniel@iogearbox.net,david@kernel.org,dhowells@redhat.com,dwmw2@infradead.org,dave@stgolabs.net,dietmar.eggemann@arm.com,eddyz87@gmail.com,emil@etsalapatis.com,ebiggers@kernel.org,georgia.garcia@canonical.com,giuseppe@scrivano.org,gnoack@google.com,hughd@google.com,ihor.solodrai@linux.dev,mingo@redhat.com,jmorris@namei.org,jack@suse.cz,jgg@nvidia.com,jlayton@kernel.org,jolsa@kernel.org,john.johansen@canonical.com,corbet@lwn.net,josef@toxicpand
 a.com,juri.lelli@redhat.com,kees@kernel.org,kprateek.nayak@amd.com,kpsingh@kernel.org,memxor@gmail.com,lennart@poettering.net,liam@infradead.org,manfred@colorfullife.com,martin.lau@linux.dev,matt@bobrowski.net,mgorman@suse.de,mhocko@suse.com,mic@digikod.net,rppt@kernel.org,neal@gompa.dev,oleg@redhat.com,paul@paul-moore.com,ptikhomirov@virtuozzo.com,peterz@infradead.org,rdunlap@infradead.org,serge@hallyn.com,sergeh@kernel.org,skhan@linuxfoundation.org,song@kernel.org,stephen.smalley.work@gmail.com,rostedt@goodmis.org,vschneid@redhat.com,vincent.guittot@linaro.org,yonghong.song@linux.dev,zygmunt.krynicki@canonical.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 05:28:36 +0000 (UTC)

--===============2141725060935679485==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mount: Support MOVE_MOUNT_T_MNTNS in move_mount()

TL;DR: The "root can be installed only once" claim for MOVE_MOUNT_T_MNTNS "/"
may not hold: a task in the namespace can umount the root with MNT_DETACH,
letting a second root be installed. Fix the docs or add real one-shot state?

> diff --git a/fs/namespace.c b/fs/namespace.c
> --- a/fs/namespace.c
> +++ b/fs/namespace.c

[ ... ]

> +/**
> + * move_mount_mntns - move a mount tree into a target mount namespace
[ ... ]
> + * Attach a detached anonymous mount tree to the mount namespace referred to
> + * by @to_dfd. If @to_pathname is "/", the tree becomes the initial root mount
> + * on top of the nullfs root of an empty mount namespace, which can happen only
> + * once. Otherwise @to_pathname must be relative and is resolved beneath the
> + * live root of the target mount namespace.

The kernel-doc says installing "/" "can happen only once", and the commit
message says the root is attached "at most once".  Is that enforced?

The only check is in do_move_mount():

>  		if (flags & MNT_TREE_MNTNS_INIT) {
>  			if (mp.parent != target_mnt_ns->root)
>  				return -EBUSY;

This only tests whether the nullfs root is covered right now.  Nothing
records that a root was installed before, and nothing prevents the installed
root from being removed.

Consider this sequence.  A manager installs tree R on an empty namespace T
with move_mount(..., T_fd, "/", MOVE_MOUNT_T_MNTNS).  When the source user
namespace is inside T's owning user namespace, attach_recursive_mnt() leaves
R unlocked, since child_user_ns == user_ns and cross_child_src is false.

A task in T with CAP_SYS_ADMIN over T->user_ns can then call
umount2("/", MNT_DETACH).  can_umount() and do_umount() accept this:
check_mnt() passes, MNT_LOCKED is not set, mnt_has_parent(R) is true because
the parent is nullfs, and MNT_DETACH skips the do_umount_root() special case.

The nullfs root of T is now uncovered, so a second MOVE_MOUNT_T_MNTNS "/"
call passes the mp.parent == target_mnt_ns->root test and installs another
root.

Should the comment and the commit message say that the root can be installed
only while nothing covers the nullfs root?  Otherwise, does the code need
real one-shot state?  The follow-up commit 1042982e4602 ("mount: Support
MOVE_MOUNT_CLONE with MOVE_MOUNT_T_MNTNS") keeps the same wording, so the
series does not address this.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47752458542
--===============2141725060935679485==--

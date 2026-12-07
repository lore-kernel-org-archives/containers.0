Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620699;
	b=W1CWbfwU0x2EhetTUPfL3cGiFVHSlkLS+eZA5mW8iyy/zXeoqMhgF6kOGfi6LpP0HFi0
	 BqHXN4K5BKb6ydoyuPLtAFhVLeWemvmsyMqT7FTYaGgSLKZvEqDVSYqnRyN3CZ0RaNgsr
	 Ignhpesu92tTllrYvAKsl2wvxhhHj1Yy36xuF7R2lImKcekmSVjhtDY8GaLn2afqQ7D9Z
	 9wHKUnPixFc6vAeBBt4LgOLCwNAZR8YonwJBJiCNXt+gsA1GRVp/dpJKkXDvjOE5yhXgj
	 ukNTYLVhgPa+1uLpqQi0Df/D1eYRl+2LaLhoJ4Rw3QHboXaeYpF0pFFvsmSqYO17P+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620699;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=86Uf17xh+ctEVc5/TOdB6o6EHem3O6ADMaiZ0C/Im0Y=;
	b=p18GZwyUPWpoz55GenuQdFos4TW+/TM314WHYnDt27Rmp/cfyv3b8wKvw9S0Z/Qwc0dF
	 eSlDQKe6Gu6kmqJEK1dWqgZSRhsThI9dtQ7hSmx8ADj9tkqK/FmShq9bRGABuT+ufkBow
	 qsLgXiLhsD057D+FdmrZtXziGtV5mrAmj8VU3e/l22blD7zCN+X7ybgfhjjJvHdRCT7Wh
	 or1tQzfB/qpn/HMC7YiRl+yTlwkFd7qxs5cPbm3Fh9HnteGL6eOtjnhdpdfPQs8BjK5vK
	 iu827LzbU5NZF5pv58abvqJcLJzrsfddMeeW0feN2tupPkBBLOSVFWip4OczwinsDOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LoXOf8qC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB13606A337;
	Mon,  7 Dec 2026 05:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LoXOf8qC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BE9B1F00936;
	Mon,  7 Dec 2026 05:18:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620699;
	bh=86Uf17xh+ctEVc5/TOdB6o6EHem3O6ADMaiZ0C/Im0Y=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=LoXOf8qC7knGRs6Sf464khOIZHGQOKzePP41Tmqgz0yh+yaLbrkyc6EyfY4z1JxvU
	 U5cNOuxICGtFPC57KSuUHm0Zqwyv31Fgcro98FMQQvt1fn6sT5/JGM6kyiiQdSRqKO
	 drQeJlWyQ5nCLSsUVFJO+YLh87HjYcYhNig7ps6WoAl1iqE44VRzHzMQMXIxy5/Ian
	 +ajQgGi56vrGs8lga/FSvQGdJHFGDauKLx62Q07KswcwR8NHf75x+ORL6L6EXDYzEw
	 2NK3FHi+v5VWYCub5sG9LYcAn5PUwco12abumL+yX0OkWgrPJkDuwf1te2PDMBqfy0
	 jeKePSoClUuFA==
Content-Type: multipart/mixed; boundary="===============0459904714036010888=="
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <714c82d75771305167df71ec145d04c0aa7b6e6cbbe2b76f30882e9325bfb04a@mail.kernel.org>
In-Reply-To: <20261207044042.3902629-23-jarkko@kernel.org>
References: <20261207044042.3902629-23-jarkko@kernel.org>
Subject: Re: [RFC PATCH v11 22/29] fs: Support FSCONFIG_SET_RUNFD in fsconfig()
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org,bpf@vger.kernel.org,containers@lists.linux.dev,linux-api@vger.kernel.org,linux-arch@vger.kernel.org,linux-doc@vger.kernel.org,linux-fsdevel@vger.kernel.org,linux-integrity@vger.kernel.org,linux-kernel@vger.kernel.org,linux-kselftest@vger.kernel.org,linux-mm@kvack.org,linux-security-module@vger.kernel.org,aleksa@amutable.com,alex@amutable.com,viro@zeniv.linux.org.uk,ast@kernel.org,akpm@linux-foundation.org,andrii@kernel.org,luto@amacapital.net,arnd@arndb.de,baolin.wang@linux.alibaba.com,bsegall@google.com,brauner@kernel.org,daniel@iogearbox.net,david@kernel.org,dhowells@redhat.com,dwmw2@infradead.org,dave@stgolabs.net,dietmar.eggemann@arm.com,eddyz87@gmail.com,emil@etsalapatis.com,ebiggers@kernel.org,georgia.garcia@canonical.com,giuseppe@scrivano.org,gnoack@google.com,hughd@google.com,ihor.solodrai@linux.dev,mingo@redhat.com,jmorris@namei.org,jack@suse.cz,jgg@nvidia.com,jlayton@kernel.org,jolsa@kernel.org,john.johansen@canonical.com,corbet@lwn.net,josef@toxicpand
 a.com,juri.lelli@redhat.com,kees@kernel.org,kprateek.nayak@amd.com,kpsingh@kernel.org,memxor@gmail.com,lennart@poettering.net,liam@infradead.org,manfred@colorfullife.com,martin.lau@linux.dev,matt@bobrowski.net,mgorman@suse.de,mhocko@suse.com,mic@digikod.net,rppt@kernel.org,neal@gompa.dev,oleg@redhat.com,paul@paul-moore.com,ptikhomirov@virtuozzo.com,peterz@infradead.org,rdunlap@infradead.org,serge@hallyn.com,sergeh@kernel.org,skhan@linuxfoundation.org,song@kernel.org,stephen.smalley.work@gmail.com,rostedt@goodmis.org,vschneid@redhat.com,vincent.guittot@linaro.org,yonghong.song@linux.dev,zygmunt.krynicki@canonical.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 05:18:12 +0000 (UTC)

--===============0459904714036010888==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> fs: Support FSCONFIG_SET_RUNFD in fsconfig()

TL;DR:
- Possible wrong behaviour: run-bound ramfs/tmpfs root may be owned by an
  unmapped id, so root of the run can't use it
- devpts uid/gid mapping check affects all contexts, undocumented

> diff --git a/fs/devpts/inode.c b/fs/devpts/inode.c
> --- a/fs/devpts/inode.c
> +++ b/fs/devpts/inode.c

[ ... ]

> @@ -231,10 +231,14 @@ static int devpts_parse_param(struct fs_context *fc, struct fs_parameter *param)
>  
>  	switch (opt) {
>  	case Opt_uid:
> +		if (!kuid_has_mapping(fc->user_ns, result.uid))
> +			return invalf(fc, "Invalid uid");
>  		opts->uid = result.uid;
>  		opts->setuid = 1;
>  		break;
>  	case Opt_gid:
> +		if (!kgid_has_mapping(fc->user_ns, result.gid))
> +			return invalf(fc, "Invalid gid");
>  		opts->gid = result.gid;
>  		opts->setgid = 1;
>  		break;

This isn't a bug, but this mapping check applies to every devpts context,
not only run-bound ones, and the commit message only mentions the
run-specific devpts changes (pty_reserve and ptmx ownership).

fs_param_is_uid() maps the value through the parsing task's namespace:

    uid = make_kuid(current_user_ns(), result->uint_32);

while the new check tests that kuid against fc->user_ns.  These differ
when the configuring task is not in the context's user namespace, for
example a remount through mount(2) from an ancestor namespace:

    do_remount()
      fs_context_for_reconfigure()      /* fc->user_ns = sb->s_user_ns */
      parse_monolithic_mount_data()
        ... devpts_parse_param()        /* kuid from current_user_ns() */

If host root remounts a container's devpts (s_user_ns maps 0 -> 100000)
with "gid=5", this used to succeed through devpts_reconfigure() and now
fails with -EINVAL "Invalid gid".

shmem_parse_one() already does the same check, so this may be intended.
Should the changelog mention it, or should it go in a separate patch?

[ ... ]

> diff --git a/fs/ramfs/inode.c b/fs/ramfs/inode.c
> --- a/fs/ramfs/inode.c
> +++ b/fs/ramfs/inode.c
> @@ -319,7 +319,7 @@ static struct file_system_type ramfs_fs_type = {
>  	.init_fs_context = ramfs_init_fs_context,
>  	.parameters	= ramfs_fs_parameters,
>  	.kill_sb	= ramfs_kill_sb,
> -	.fs_flags	= FS_USERNS_MOUNT,
> +	.fs_flags	= FS_USERNS_MOUNT | FS_RUNFD_MOUNT,
>  };

Can the root directory of a run-bound ramfs end up owned by an id that is
unmapped in the run?

ramfs_fill_super() calls ramfs_get_inode(sb, NULL, S_IFDIR | mode, 0), which
uses inode_init_owner(&nop_mnt_idmap, ...), so i_uid/i_gid come from
current_fsuid()/current_fsgid() of whoever runs FSCONFIG_CMD_CREATE, i.e.
the external manager.  The default mode is RAMFS_DEFAULT_MODE (0755), and
ramfs_parse_param() accepts only mode=, so uid=/gid= cannot change it.

The commit message says the manager's fsuid may be unmapped in the run, and
mknod_ptmx() handles that for devpts by switching to make_kuid(sb->s_user_ns, 0)
when fc->run_bound is set.  For ramfs there is no equivalent.  If the manager
is host root with a 0->100000 mapping in the run, or an unprivileged manager
whose subuid map omits its own uid, the root directory appears in the run as
overflowuid:overflowgid with mode 0755.

Root of the run then cannot create entries in it, since generic_permission()
falls back to capable_wrt_inode_uidgid(CAP_DAC_OVERRIDE) and
privileged_wrt_inode_uidgid() fails for an unmapped inode uid/gid.  It also
cannot chown() or chmod() the directory.

With CONFIG_SHMEM tmpfs the same thing happens, since shmem_init_fs_context()
sets ctx->uid = current_fsuid() and fsconfig_set_run() re-runs it as the
manager, although the 1777 default mode and the uid=/gid= options make it
less severe there.

Should the run-bound case for ramfs/tmpfs also default the root owner to
root of the run when it is mapped, as devpts now does for ptmx?  If not,
should the limitation be documented?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47752458542
--===============0459904714036010888==--
